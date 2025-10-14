# Класс Puppet для настройки сети
class PuppetNetworkConfig
  # Конструктор класса
  def initialize(interface_name, ip_address, netmask, gateway)
    @interface_name = interface_name
    @ip_address = ip_address
    @netmask = netmask
    @gateway = gateway
  end

  # Метод для генерации конфигурации интерфейса
  def generate_interface_config
    config = <<~CONFIG
      # Конфигурация интерфейса #{@interface_name}
      network_config {
        device => '#{@interface_name}',
        bootproto => 'static',
        ipaddr => '#{@ip_address}',
        netmask => '#{@netmask}',
        gateway => '#{@gateway}',
        onboot => 'yes',
      }
    CONFIG
    config
  end

  # Метод для вывода информации о конфигурации
  def print_config
    puts generate_interface_config
  end
end

# Пример использования
# my_network = PuppetNetworkConfig.new('eth0', '192.168.1.10', '255.255.255.0', '192.168.1.1')
# my_network.print_config