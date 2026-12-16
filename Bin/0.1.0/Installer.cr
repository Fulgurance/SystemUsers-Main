class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "bin",
                uid: 1,
                group: 1,
                comment: "bin",
                homeDirectory: "/dev/null",
                shell: "/usr/bin/false")
    end

    def uninstall
        deleteUser(name: "bin")
    end

end
