class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "ntp",
                uid: 123,
                group: 123,
                createHome: false)
    end

    def uninstall
        deleteUser(name: "ntp")
    end

end
