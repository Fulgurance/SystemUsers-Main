class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "polkitd",
                uid: 27,
                group: "polkitd",
                comment: "PolicyKit Daemon Owner",
                homeDirectory: "/etc/polkit-1",
                shell: "/bin/false")
    end

    def uninstall
        deleteUser(name: "polkitd")
    end

end
