# Класс Puppet для настройки сети
class network_config {

  # Параметры интерфейса
  $interface_name = 'eth1'
  $ip_address = '192.168.1.10'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'

  # Ресурс для управления файлом конфигурации интерфейса
  # В данном примере предполагается система на базе RedHat/Fedora
  file { "/etc/sysconfig/network-scripts/ifcfg-${interface_name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "DEVICE=${interface_name}\nBOOTPROTO=static\nIPADDR=${ip_address}\nNETMASK=${netmask}\nGATEWAY=${gateway}\nONBOOT=yes\n",
  }

  # Пример ресурса для управления сетевым сервисом
  service { 'network':
    ensure => running,
    enable => true,
    require => File["/etc/sysconfig/network-scripts/ifcfg-${interface_name}"], # Зависимость от файла конфигурации
  }
}