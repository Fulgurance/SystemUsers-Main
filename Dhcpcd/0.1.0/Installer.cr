class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "dhcpcd",
                uid: 52,
                group: "dhcpcd",
                comment: "dhcpcd PrivSep",
                homeDirectory: "/var/lib/dhcpcd",
                shell: "/bin/false")
    end

    def uninstall
        deleteUser(name: "dhcpcd")
    end

end
