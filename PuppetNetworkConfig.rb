# A sample Puppet class for network configuration
class PuppetNetworkConfig {
  # This would typically be defined in a Puppet manifest
  # and applied to nodes in a Puppet infrastructure.

  # Example parameters for network configuration
  param String $interface = 'eth0',
  param String $ip_address,
  param String $netmask = '255.255.255.0',
  param String $gateway,
  param Optional[Array[String]] $dns_servers = undef

  # Resource declaration for network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/network_interface.erb'),
    notify  => Exec['restart_networking'],
  }

  # Exec resource to restart networking
  exec { 'restart_networking':
    command     => '/sbin/ifdown ${interface} && /sbin/ifup ${interface}',
    refreshonly => true,
  }

  # Optional DNS configuration
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      content => epp('puppet_network_config/resolv.conf.epp', { 'dns_servers' => $dns_servers }),
    }
  }
}