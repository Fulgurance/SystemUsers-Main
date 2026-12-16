class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "lp",
                uid: 9,
                group: "lp",
                comment: "Print Service User",
                homeDirectory: "/var/spool/cups",
                shell: "/bin/false")
    end

    def uninstall
        deleteUser(name: "lp")
    end

end
