class Target < ISM::UserSoftware

    Name = "ism"
    Uid = SecurityId
    Group = SecurityId
    Comment = "Special user for system management"
    HomeDirectory = "/var/lib/ism"
    Shell = "/bin/bash"
    CreateHome = true
    System = true

end
