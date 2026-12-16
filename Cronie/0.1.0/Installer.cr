class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "cronie",
                uid: 20,
                group: 20,
                comment: "cronie",
                homeDirectory: "/cronie",
                shell: "/bin/bash")
    end

    def uninstall
        deleteUser(name: "cronie")
    end

end
