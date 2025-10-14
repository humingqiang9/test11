user "testuser" do
  comment "Test User Account"
  home "/home/testuser"
  shell "/bin/bash"
  # Note: Setting passwords in recipes requires careful handling and is often done via encrypted data bags or other secure methods in production.
  # For demonstration, the password attribute is omitted here.
  action :create
end