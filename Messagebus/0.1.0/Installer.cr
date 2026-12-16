class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "messagebus",
                uid: 18,
                group: 18,
                comment: "D-Bus Message Daemon User",
                homeDirectory: "/run/dbus",
                shell: "/usr/bin/false")
    end

    def uninstall
        deleteUser(name: "messagebus")
    end

end
