class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "uuidd",
                uid: 80,
                group: 80,
                comment: "UUID Generation Daemon User",
                homeDirectory: "/dev/null",
                shell: "/usr/bin/false")
    end

    def uninstall
        deleteUser(name: "uuidd")
    end

end
