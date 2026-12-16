class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "sddm",
                uid: 219,
                group: 219,
                supplementaryGroups: ["video"],
                homeDirectory: "/var/lib/sddm",
                createHome: true)
    end

    def uninstall
        deleteUser(name: "sddm")
    end

end
