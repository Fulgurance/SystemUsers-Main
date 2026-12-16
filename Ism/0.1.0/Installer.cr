class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "ism",
                uid: systemId.to_u32,
                group: systemId.to_u32,
                comment: "Special user for system management",
                homeDirectory: "/var/lib/ism",
                shell: "/bin/bash",
                createHome: true,
                system: true)
    end

end
