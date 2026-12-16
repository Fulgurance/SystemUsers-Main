class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "dnsmasq",
                uid: 275,
                group: 275,
                comment: "Dnsmasq",
                shell: "/bin/bash")
    end

    def uninstall
        deleteUser(name: "dnsmasq")
    end

end
