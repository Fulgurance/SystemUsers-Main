class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "pulse",
                uid: 171,
                group: 171,
                supplementaryGroups: ["pulse", "audio"],
                homeDirectory: "/var/run/pulse",
                createHome: true)
    end

    def uninstall
        deleteUser(name: "pulse")
    end

end
