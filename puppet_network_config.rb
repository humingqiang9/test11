# Класс Puppet для настройки сети
class NetworkConfig {
  # Параметры класса
  # Принимает хэш интерфейсов, где ключ - имя интерфейса, а значение - хэш настроек
  # Пример:
  # $interfaces = {
  #   'eth0' => {
  #     'ip' => '192.168.1.10',
  #     'netmask' => '255.255.255.0',
  #     'gateway' => '192.168.1.1',
  #   },
  #   'eth1' => {
  #     'ip' => '10.0.0.10',
  #     'netmask' => '255.255.0.0',
  #   }
  # }

  # Основной ресурс для управления сетевыми интерфейсами
  # Здесь используется абстрактный ресурс, предполагая наличие соответствующего провайдера в Puppet
  define network_interface($name, $ip, $netmask, $gateway = undef) {
    # Ресурс Puppet для управления файлом конфигурации интерфейса
    # Этот пример использует файл как упрощённое представление
    # В реальной реализации используется провайдер для конкретной ОС (например, network_interface)
    file { "/etc/network/interfaces.d/${name}":
      ensure  => file,
      content => template('network_config/interface.erb'),
      notify  => Exec['restart_network'],
    }
  }

  # Цикл по переданным интерфейсам для их настройки
  create_resources(network_interface, $interfaces)

  # Команда для перезапуска сетевого сервиса после изменений
  exec { 'restart_network':
    command     => '/sbin/service networking restart',
    refreshonly => true,
  }
}