# Puppet manifest to install Apache web server

class apache_install {
  package { 'httpd':
    ensure => installed,
  }

  service { 'httpd':
    ensure  => running,
    enable  => true,
    require => Package['httpd'],
  }

  # Basic firewall rule to allow HTTP traffic (example for iptables)
  exec { 'open_http_port':
    command     => '/usr/sbin/iptables -A INPUT -p tcp --dport 80 -j ACCEPT',
    onlyif      => "/usr/sbin/iptables -C INPUT -p tcp --dport 80 -j ACCEPT || echo 'missing'",
    require     => Service['httpd'],
    notify      => Exec['reload_iptables'],
  }

  exec { 'reload_iptables':
    command => '/usr/sbin/service iptables reload',
    onlyif  => '/usr/bin/test -f /etc/init.d/iptables', # Only run if iptables service exists
  }
}

# Apply the class
include apache_install