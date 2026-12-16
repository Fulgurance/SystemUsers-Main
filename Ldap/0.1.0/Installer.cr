class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "ldap",
                uid: 83,
                group: "ldap",
                comment: "OpenLDAP Daemon Owner",
                homeDirectory: "/var/lib/openldap",
                shell: "/bin/false")
    end

    def uninstall
        deleteUser(name: "ldap")
    end

end
