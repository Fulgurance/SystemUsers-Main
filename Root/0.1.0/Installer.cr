class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "root",
                uid: 0,
                group: 0,
                comment: "root",
                homeDirectory: "/root",
                shell: "/bin/bash")
    end

end
