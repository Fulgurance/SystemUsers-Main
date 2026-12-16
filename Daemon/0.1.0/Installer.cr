class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "daemon",
                uid: 6,
                group: 6,
                comment: "Daemon User",
                homeDirectory: "/dev/null",
                shell: "/usr/bin/false")
    end

    def uninstall
        deleteUser(name: "daemon")
    end

end
