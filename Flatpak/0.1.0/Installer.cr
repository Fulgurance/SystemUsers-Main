class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "flatpak", uid: 313, group: "flatpak")
    end

    def uninstall
        deleteUser(name: "flatpak")
    end

end
