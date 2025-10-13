# Класс Puppet для настройки сети
class NetworkConfig
  # Инициализирует объект NetworkConfig с параметрами интерфейса
  def initialize(interface_name, ip_address, netmask, gateway = nil)
    @interface_name = interface_name
    @ip_address = ip_address
    @netmask = netmask
    @gateway = gateway
  end

  # Генерирует строку конфигурации интерфейса для Linux (например, /etc/network/interfaces)
  def generate_linux_interface_config
    config = "auto #{@interface_name}\n"
    config += "iface #{@interface_name} inet static\n"
    config += "    address #{@ip_address}\n"
    config += "    netmask #{@netmask}\n"
    config += "    gateway #{@gateway}\n" if @gateway
    config
  end

  # Выводит информацию о текущей конфигурации
  def print_config
    puts "Конфигурация интерфейса: #{@interface_name}"
    puts "IP-адрес: #{@ip_address}"
    puts "Маска подсети: #{@netmask}"
    puts "Шлюз: #{@gateway}" if @gateway
  end
end

# Пример использования
config = NetworkConfig.new('eth0', '192.168.1.10', '255.255.255.0', '192.168.1.1')
config.print_config
puts "\nКонфигурация для файла /etc/network/interfaces:"
puts config.generate_linux_interface_config