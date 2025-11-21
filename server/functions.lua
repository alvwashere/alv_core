local function MySQL_Update(query, args)
    return MySQL.update.await(query, args)
end

local function CreatePlayer(source, identifier, userData)
    local player = {}

    player.source = source
    player.identifier = identifier
    player.job = userData.job or 'unemployed'
    player.grade = userData.grade or 0
    player.accounts = {}

    for k, v in pairs(Config.Accounts) do
        player.accounts.k = userData[acccounts.k] or Config.Accounts[k][startAmount]
    end

    player.getMoney = function(type)
        return player.accounts.type or 0
    end

    player.addMoney = function(type, amount)
        if not player.accounts.type then return end
        
        player.accounts.type = player.accounts.type + amount
        player.save()
    end

    player.removeMoney = function(type, amount)
        if not player.accounts.type then return end
        
        player.accounts.type = player.accounts.type - amount
        player.save()
    end

    player.save = function() -- currently only saves two accounts, going to figure out how i approach this soon as config will allow more than default
        MySQL_Update('UPDATE '..Config.SQL.UserTable..' SET money = ?, bank = ?, job = ?, job_grade = ? WHERE identifier = ?' {
            player.accounts.cash,
            player.accounts.bank,
            player.job,
            player.grade,
            player.identifier,
        })
    end

    return player
end