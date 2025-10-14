# Класс Puppet для настройки сети
class NetworkConfig {
  # Параметры по умолчанию для интерфейса eth0
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4'],
} {
  # Управление файлом конфигурации интерфейса (например, /etc/network/interfaces в Debian/Ubuntu)
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('network_config/network_interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['net-tools'],
    notify  => Exec['restart_networking'],
  }

  # Управление файлом resolv.conf для DNS
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('network_config/resolv_conf.epp', {
      servers => $dns_servers,
    }),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Команда для перезапуска службы сети после изменений
  exec { 'restart_networking':
    command     => '/sbin/ifdown ${interface} && /sbin/ifup ${interface}',
    refreshonly => true,
  }

  # Убедитесь, что пакет net-tools установлен
  package { 'net-tools':
    ensure => installed,
  }
}