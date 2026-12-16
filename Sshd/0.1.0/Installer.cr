class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "sshd",
                uid: 50,
                group: "sshd",
                comment: "sshd PrivSep",
                homeDirectory: "/var/lib/sshd",
                shell: "/bin/false")
    end

    def uninstall
        deleteUser(name: "sshd")
    end

end
