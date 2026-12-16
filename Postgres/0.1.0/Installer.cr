class Target < ISM::VirtualSoftware

    def install
        super

        addUser(name: "postgres",
                uid: 41,
                group: "postgres",
                comment: "PostgreSQL Server",
                homeDirectory: "/srv/pgsql/data")
    end

    def uninstall
        deleteUser(name: "postgres")
    end

end
