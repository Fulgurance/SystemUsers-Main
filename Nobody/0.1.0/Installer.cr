class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "nobody",
                uid: 65534,
                group: 65534,
                comment: "Unprivileged User",
                homeDirectory: "/dev/null",
                shell: "/usr/bin/false")
    end

    def uninstall
        deleteUser(name: "nobody")
    end

end
