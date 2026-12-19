local function geniter(_, iter, state, var)
	return function()
		local r = table.pack(iter(state, var))
		var = r[1]
		if var == nil then
			return false
		end
		return true, table.unpack(r, 1, r.n)
	end
end

local function fn_shared_1(arg, arg2)
	if type(sethiddenproperty) ~= "function" then
		return false
	end

	local ok = pcall(function()
		sethiddenproperty(workspace, "StreamingTargetRadius", arg)
	end)

	local ok2 = pcall(function()
		sethiddenproperty(workspace, "StreamingMinRadius", arg2)
	end)

	if ok then
		return ok2
	end
	return ok
end

local function fn_shared_2()
	local state = 1
	local v, v2, i_1, __fit54, __fis54, __fic54, v3, i_0, F_0, F_1, s_0, s_1, m_0

	while true do
		if state == 1 then
			if type(getgc) ~= "function" or type(debug.getupvalues) ~= "function" then
				return false
			end
			local v4, v5, v6 = ipairs(getgc(true))
			v = nil
			v2 = nil

			i_1 = geniter({}, v4, v5, v6)
			__fit54, __fis54, __fic54 = v4, v5, v6
			state = 2
		elseif state == 2 then
			local v4
			v4, v3 = __fit54(__fis54, __fic54)
			__fic54 = v4

			if v4 == nil then
				state = 3
			elseif type(v3) ~= "function" then
				state = 4
			else
				state = 5
			end
		elseif state == 3 then
			i_1 = i_0

			if not v or not v2 then
				return false
			end
			state = 6
		elseif state == 4 then
			if v then
				if v2 then
					state = 8
				else
					state = 7
				end
			else
				state = 2
			end
		elseif state == 5 then
			local ok, result = pcall(debug.info, v3, "n")

			if ok then
				local ok2, result2

				if result == "UncoverTilesAroundPlayer" or result == "UpdateRow" then
					ok2, result2 = pcall(debug.info, v3, "s")

					if ok2 and string.find(tostring(result2), "MapDrawClient", 1, true) then
						if result ~= "UncoverTilesAroundPlayer" then
							v2 = v3

							if v then
								state = 8
							else
								state = 9
							end
						else
							v = v3

							if v2 then
								state = 8
							else
								state = 7
							end
						end
					else
						state = 4
					end
				else
					state = 4
				end
			else
				state = 4
			end
		elseif state == 6 then
			local v4 = debug.getupvalues(v)
			local v5

			if v4 then
				v5 = v4[4]
				v4 = v4[5]
			else
				v5 = v4
			end

			if type(v5) ~= "table" then
				return false
			else
				local tbl = {}
				local v6, v7, v8 = pairs(v5)

				i_1 = geniter({}, v6, v7, v8)

				for k, v9 in v6, v7, v8 do
					local exitTo = nil

					while true do
						if type(v9) ~= "table" then
							exitTo = 1
						else
							local v10, v11, v12 = pairs(v9)

							local i_2 = geniter({}, v10, v11, v12)

							for k2, v13 in v10, v11, v12 do
								exitTo = nil

								while true do
									if v13 ~= "Fog" then
										exitTo = 1
									else
										v9[k2] = "Discovered"
										tbl[k] = true
										local flag = type(v4) == "table" and (v4[k] and v4[k][k2])

										if type(flag) ~= "table" then
											exitTo = 1
											break
										else
											for _, v14 in pairs(flag) do
												if typeof(v14) == "Instance" then
													if v14:IsA("GuiObject") then
														v14.Visible = true
													end
												end
											end

											local v14 = table.pack(i_2())

											if v14[1] then
												k2 = v14[2]
												v13 = v14[3]
												continue
											end
										end
									end
									break
								end

								if exitTo == 1 then
									continue
								end
								break
							end

							i_2 = i_1

							local v13 = table.pack(i_1())

							if v13[1] then
								k = v13[2]
								v9 = v13[3]
								continue
							end
						end
						break
					end

					if exitTo == 1 then
						continue
					end
					break
				end

				i_1 = i_0

				local v9, v10, v11 = pairs(tbl)
				local n = 0

				i_1 = geniter({}, v9, v10, v11)

				for k in v9, v10, v11 do
					pcall(v2, k)
					n += 1

					if n % 8 == 0 then
						task.wait()
					end
				end

				return true
			end
		elseif state == 7 then
			local v4 = table.pack(i_1())

			if v4[1] then
				v3 = v4[3]

				if type(v3) ~= "function" then
					state = 7
				else
					state = 5
				end
			else
				state = 3
			end
		elseif state == 8 then
			i_1 = i_0

			state = 6
		elseif state == 9 then
			local v4 = table.pack(i_1())

			if v4[1] then
				v3 = v4[3]

				if type(v3) ~= "function" then
					state = 9
				else
					state = 5
				end
			else
				state = 3
			end
		end
	end
end

local state = 1
local lib, Players, RunService, localPlayer, ReplicatedStorage, HttpService, Workspace, ProximityPromptService, fn, fn2, nowUsingTheme, fn3, flag, fn4, v, UserInputService, screenGui, textButton, n, hui, v2, v3, v4, v5, n2, v6, v7, v8, v9, v10, configManager, v11, flag2, flag3, flag4, v12, fn5, fn6, fn7, fn8, fn9, fn10, v13, v14, v15, v16, v17, v18, i_0, F_0, s_0, m_0, v19, fn11, genv, tbl, v20, toggle, tbl2, callback

while true do
	if state == 1 then
		local StarterGui = game:GetService("StarterGui")
		local genv2

		if getgenv then
			genv2 = getgenv() or _G
		else
			genv2 = _G
		end

		local fnRunning = genv2.Fn_Running

		if fnRunning or genv2.fn_running then
			warn("[Fn] Script is already running.")

			pcall(function()
				StarterGui:SetCore("SendNotification", { Title = "Xander", Text = "Script already running.", Duration = 6 })
			end)

			return
		end

		genv2.Fn_Running = true
		genv2.fn_running = true

		pcall(function()
			StarterGui:SetCore("SendNotification", { Title = "Xander", Text = "Loading Xander...", Duration = 6 })
		end)

		lib = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
		Players = game:GetService("Players")
		RunService = game:GetService("RunService")
		localPlayer = Players.LocalPlayer
		ReplicatedStorage = game:GetService("ReplicatedStorage")
		game:GetService("Lighting")
		local UserInputService2 = game:GetService("UserInputService")
		HttpService = game:GetService("HttpService")
		Workspace = game:GetService("Workspace")
		ProximityPromptService = game:GetService("ProximityPromptService")
		local ContentProvider = game:GetService("ContentProvider")
		local v21 = http_request
		local request_, v22
		local v23

		if v21 then
			request_ = v21
		else
			local v24 = request

			if v24 then
				request_ = v24
			else
				local v25

				if syn then
					local request_2 = syn.request

					if request_2 then
						request_ = request_2
					else
						v25 = fluxus
						request_ = v25 and fluxus.request
					end
				else
					v25 = fluxus
					request_ = v25 and fluxus.request
				end
			end
		end
		v23 = getcustomasset
		v22 = v23 or getsynasset

		local v24 = makefolder
		local tbl3, fetch

		if v24 then
			local v25 = v24
			tbl3 = {}

			fetch = function(arg, arg2)
				local v26 = arg
				local tbl4 = arg2 or {}
				local rootDir = tbl4.RootDir or "Assets"
				local str = rootDir .. "/" .. (tbl4.SubDir or "Data")
				local attempts = tbl4.Attempts or 3
				local minimumSize = tbl4.MinimumSize or 120
				local proxy = tbl4.Proxy or ""
				local forceUpdate = tbl4.ForceUpdate or false

				if not isfolder(rootDir) then
					v25(rootDir)
				end

				if not isfolder(str) then
					v25(str)
				end

				local tbl5 = {}
				local tbl6 = {}
				local v27, v28, v29 = pairs(v26)

				local i_1 = geniter({}, v27, v28, v29)
				local F_1, s_1

				for k, v30 in v27, v28, v29 do
					local str2

					if v30:find("?") then
						str2 = "&"
					else
						str2 = "?"
					end

					local str3 = v30 .. str2 .. "v=" .. tostring(os.time())
					local str4 = tostring(k):gsub("[^%w_%-]", "")
					local match = v30:match("%.([%w]+)$") or "png"
					local str5 = string.format("%s/%s.%s", str, str4, match)
					local ok, result = pcall(readfile, str5)
					local s_2, F_2, i_2, v31

					if forceUpdate or not ok or not result or #result < minimumSize then
						if request_ then
							s_2 = 1
							F_2 = attempts + 0
							i_2 = 1 - s_2
							i_2 += s_2

							if i_2 <= F_2 then
								while true do
									v31 = request_({ Url = proxy .. str3, Method = "GET" })

									if v31 and v31.StatusCode == 200 and v31.Body and minimumSize <= #v31.Body then
										writefile(str5, v31.Body)
										break
									else
										task.wait(0.25)
										i_2 += s_2
										if i_2 <= F_2 then
											continue
										end
									end
									break
								end
							end

							i_2 = i_1
							F_2 = F_1
							s_2 = s_1
						end
					end

					if isfile(str5) then
						local ok2, result2 = pcall(v22, str5)

						if ok2 then
							if result2 then
								tbl5[k] = { id = result2, ext = match }
								tbl6[#tbl6 + 1] = result2
							end
						end
					end
				end

				local i_0
				i_1 = i_0
				local F_0
				F_1 = F_0
				local s_0
				s_1 = s_0

				return tbl5
			end
		else
			local function fn12()
			end

			tbl3 = {}

			fetch = function(arg, arg2)
				local v25 = arg
				local tbl4 = arg2 or {}
				local rootDir = tbl4.RootDir or "Assets"
				local str = rootDir .. "/" .. (tbl4.SubDir or "Data")
				local attempts = tbl4.Attempts or 3
				local minimumSize = tbl4.MinimumSize or 120
				local proxy = tbl4.Proxy or ""
				local forceUpdate = tbl4.ForceUpdate or false

				if not isfolder(rootDir) then
					fn12()
				end

				if not isfolder(str) then
					fn12()
				end

				local tbl5 = {}
				local tbl6 = {}
				local v26, v27, v28 = pairs(v25)

				local i_1 = geniter({}, v26, v27, v28)
				local F_1, s_1

				for k, v29 in v26, v27, v28 do
					local str2

					if v29:find("?") then
						str2 = "&"
					else
						str2 = "?"
					end

					local str3 = v29 .. str2 .. "v=" .. tostring(os.time())
					local str4 = tostring(k):gsub("[^%w_%-]", "")
					local match = v29:match("%.([%w]+)$") or "png"
					local str5 = string.format("%s/%s.%s", str, str4, match)
					local ok, result = pcall(readfile, str5)
					local s_2, F_2, i_2, v30

					if forceUpdate or not ok or not result or #result < minimumSize then
						if request_ then
							s_2 = 1
							F_2 = attempts + 0
							i_2 = 1 - s_2
							i_2 += s_2

							if i_2 <= F_2 then
								while true do
									v30 = request_({ Url = proxy .. str3, Method = "GET" })

									if v30 and v30.StatusCode == 200 and v30.Body and minimumSize <= #v30.Body then
										writefile(str5, v30.Body)
										break
									else
										task.wait(0.25)
										i_2 += s_2
										if i_2 <= F_2 then
											continue
										end
									end
									break
								end
							end

							i_2 = i_1
							F_2 = F_1
							s_2 = s_1
						end
					end

					if isfile(str5) then
						local ok2, result2 = pcall(v22, str5)

						if ok2 then
							if result2 then
								tbl5[k] = { id = result2, ext = match }
								tbl6[#tbl6 + 1] = result2
							end
						end
					end
				end

				local i_0
				i_1 = i_0
				local F_0
				F_1 = F_0
				local s_0
				s_1 = s_0

				return tbl5
			end
		end

		tbl3.Fetch = fetch

		lib:AddTheme({
			Name = "Mid Summer",
			Accent = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#FFD194"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#FF7E5F"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FF5F6D"), Transparency = 0 },
			}, { Rotation = 45 }),
			Dialog = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#FFF3E0"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#FFE0B2"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FFD194"), Transparency = 0 },
			}, { Rotation = 45 }),
			Outline = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#FF8C42"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#FF7E5F"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FF6A88"), Transparency = 0 },
			}, { Rotation = 45 }),
			Text = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#6B4226"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#8B4513"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#A0522D"), Transparency = 0 },
			}, { Rotation = 45 }),
			Placeholder = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#D9B08C"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#C68642"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#B5651D"), Transparency = 0 },
			}, { Rotation = 45 }),
			Background = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#FFE5B4"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#FFC87C"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FFAA5C"), Transparency = 0 },
			}, { Rotation = 45 }),
			Button = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#FFAA5C"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#FF7E5F"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FF5F6D"), Transparency = 0 },
			}, { Rotation = 45 }),
			Icon = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#FF7F50"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#FF6A88"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FF5F6D"), Transparency = 0 },
			}, { Rotation = 45 }),
		})

		lib:AddTheme({
			Name = "Lunar Moon",
			Accent = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#232526"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#636363"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#E0E0E0"), Transparency = 0 },
			}, { Rotation = 90 }),
			Dialog = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#1C1C1C"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#3A3A3A"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#636363"), Transparency = 0 },
			}, { Rotation = 90 }),
			Outline = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#B0B0B0"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#C0C0C0"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#E0E0E0"), Transparency = 0 },
			}, { Rotation = 90 }),
			Text = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#FFFFFF"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#D9D9D9"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#BFBFBF"), Transparency = 0 },
			}, { Rotation = 90 }),
			Placeholder = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#A0A0A0"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#B0B0B0"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#C0C0C0"), Transparency = 0 },
			}, { Rotation = 90 }),
			Background = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#101010"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#3A3A3A"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#636363"), Transparency = 0 },
			}, { Rotation = 90 }),
			Button = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#3A3A3A"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#636363"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#A2A2A2"), Transparency = 0 },
			}, { Rotation = 90 }),
			Icon = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#C0C0C0"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#E0E0E0"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FFFFFF"), Transparency = 0 },
			}, { Rotation = 90 }),
		})

		lib:AddTheme({
			Name = "Winter Frost",
			Accent = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#D0E8F2"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#A0D4F2"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#70C0F2"), Transparency = 0 },
			}, { Rotation = 45 }),
			Dialog = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#E0F7FF"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#B0EFFF"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#80E7FF"), Transparency = 0 },
			}, { Rotation = 45 }),
			Outline = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#70C0F2"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#50B0E0"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#30A0D0"), Transparency = 0 },
			}, { Rotation = 45 }),
			Text = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#0D3B66"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#145DA0"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#1E81B0"), Transparency = 0 },
			}, { Rotation = 45 }),
			Placeholder = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#7FB3D5"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#5FA2C5"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#3F91B5"), Transparency = 0 },
			}, { Rotation = 45 }),
			Background = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#E6F0FA"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#CDE0F5"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#B4D1F0"), Transparency = 0 },
			}, { Rotation = 45 }),
			Button = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#50B0E0"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#30A0D0"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#108FC0"), Transparency = 0 },
			}, { Rotation = 45 }),
			Icon = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#30A0D0"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#108FC0"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#0D81B0"), Transparency = 0 },
			}, { Rotation = 45 }),
		})

		lib:AddTheme({
			Name = "Xander Blood",
			Accent = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#4A0C17"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#9A142B"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#EA304C"), Transparency = 0 },
			}, { Rotation = 45 }),
			Dialog = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#0A080A"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#190B0F"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#2B0E14"), Transparency = 0 },
			}, { Rotation = 45 }),
			Outline = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#EA304C"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#C51E3C"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#9A142B"), Transparency = 0 },
			}, { Rotation = 45 }),
			Text = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#FFFFFF"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#E0E0E0"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#C0C0C0"), Transparency = 0 },
			}, { Rotation = 45 }),
			Placeholder = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#B49AA0"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#8A6F75"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#5D464C"), Transparency = 0 },
			}, { Rotation = 45 }),
			Background = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#08090D"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#111116"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#1B0E12"), Transparency = 0 },
			}, { Rotation = 45 }),
			Button = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#9A142B"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#EA304C"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FF5B70"), Transparency = 0 },
			}, { Rotation = 45 }),
			Icon = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#EA304C"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#FF5B70"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FF8898"), Transparency = 0 },
			}, { Rotation = 45 }),
		})

		lib:AddTheme({
			Name = "Lunar Abyss",
			Accent = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#0D0D1A"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#1A1A33"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#2E2E5C"), Transparency = 0 },
			}, { Rotation = 90 }),
			Dialog = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#101026"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#1A1A3D"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#333366"), Transparency = 0 },
			}, { Rotation = 90 }),
			Outline = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#2E2E5C"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#404080"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#5050A0"), Transparency = 0 },
			}, { Rotation = 90 }),
			Text = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#A0A0FF"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#C0C0FF"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#E0E0FF"), Transparency = 0 },
			}, { Rotation = 90 }),
			Placeholder = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#6060A0"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#8080C0"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#A0A0E0"), Transparency = 0 },
			}, { Rotation = 90 }),
			Background = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#0A0A1A"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#1A1A33"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#2E2E5C"), Transparency = 0 },
			}, { Rotation = 90 }),
			Button = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#404080"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#5050A0"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#6060C0"), Transparency = 0 },
			}, { Rotation = 90 }),
			Icon = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#6060C0"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#8080E0"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#A0A0FF"), Transparency = 0 },
			}, { Rotation = 90 }),
		})

		lib:AddTheme({
			Name = "Lunar Eclipse",
			Accent = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#33001A"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#660033"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#99004D"), Transparency = 0 },
			}, { Rotation = 45 }),
			Dialog = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#1A0014"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#330028"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#66003F"), Transparency = 0 },
			}, { Rotation = 45 }),
			Outline = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#99004D"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#CC3366"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FF6699"), Transparency = 0 },
			}, { Rotation = 45 }),
			Text = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#FFE6F0"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#FFB3CC"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FF80A0"), Transparency = 0 },
			}, { Rotation = 45 }),
			Placeholder = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#CC6699"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#FF99CC"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FFB3D9"), Transparency = 0 },
			}, { Rotation = 45 }),
			Background = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#1A0014"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#330028"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#66003F"), Transparency = 0 },
			}, { Rotation = 45 }),
			Button = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#66003F"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#99004D"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#CC3366"), Transparency = 0 },
			}, { Rotation = 45 }),
			Icon = lib:Gradient({
				["0"] = { Color = Color3.fromHex("#99004D"), Transparency = 0 },
				["50"] = { Color = Color3.fromHex("#CC3366"), Transparency = 0 },
				["100"] = { Color = Color3.fromHex("#FF6699"), Transparency = 0 },
			}, { Rotation = 45 }),
		})

		local function fn12(arg)
			if makefolder then
				if isfolder then
					if not isfolder(arg) then
						pcall(makefolder, arg)
						return
					end
				end
			end
		end

		fn = function(arg, arg2)
			if isfile then
				if readfile then
					if isfile(arg) then
						local function fn13()
							return HttpService:JSONDecode(readfile(arg))
						end

						local ok, result = pcall(fn13)

						if ok then
							if type(result) == "table" then
								return 200607128, result
							end
						end

						return 200607128, arg2
					end

					return 200607128, arg2
				end

				return 200607128, arg2
			end

			return 200607128, arg2
		end

		fn2 = function(arg, arg2)
			if type(writefile) ~= "function" then
				return false
			end

			return (pcall(function()
				writefile(arg, HttpService:JSONEncode(arg2))
			end))
		end

		fn12("WindUI")
		fn12("WindUI/99NightsInTheForest")
		fn12("Xander_99Nights")
		local json, v25 = fn("Xander_99Nights/WindowPrefs.json", {})
		local theme = v25.Theme
		local touchEnabled, osPlatform

		if not theme then
			theme = "Xander Blood"
		end
		if lib:GetThemes()[theme] then
			nowUsingTheme = theme
		else
			nowUsingTheme = "Xander Blood"
		end
		lib:SetTheme(nowUsingTheme)

		fn3 = function()
			fn2("Xander_99Nights/WindowPrefs.json", { Theme = nowUsingTheme })
		end

		flag = true
		touchEnabled = UserInputService2.TouchEnabled

		if player then
			if player.OsPlatform then
				osPlatform = player.OsPlatform

				if osPlatform == Enum.Platform.IOS or osPlatform == Enum.Platform.Android then
					touchEnabled = true
				end
			end
		end

		local function fn13(arg, arg2, arg3)
			local n6 = #arg
			local str = ""
			local s_1 = 1
			local F_1 = n6 + 0
			local i_1 = 1 - s_1
			i_1 += s_1

			if i_1 <= F_1 then
				local v26 = i_1

				while true do
					local n7 = (v26 - 1) / math.max(n6 - 1, 1)
					local n8 = math.floor(arg2.R * 255 + (arg3.R * 255 - arg2.R * 255) * n7)
					local n9 = math.floor(arg2.G * 255 + (arg3.G * 255 - arg2.G * 255) * n7)
					local n10 = math.floor(arg2.B * 255 + (arg3.B * 255 - arg2.B * 255) * n7)
					local str2 = arg:sub(v26, v26)
					str ..= string.format("<font color=\"rgb(%d,%d,%d)\">%s</font>", n8, n9, n10, str2)
					i_1 += s_1

					if i_1 <= F_1 then
						v26 = i_1
					else
						break
					end
				end
			end

			return str, 350631799
		end

		fn4 = function(arg, arg2, arg3, arg4)
			if flag then
				local str = tostring(arg or "Notice")

				if not str:lower():find("xander", 1, true) then
					str = "Xander | " .. str
				end

				lib:Notify({ Title = str, Content = arg2 or "No content", Icon = arg3 or "check", Duration = arg4 })
				return
			end
		end

		local v26 = lib
		local createWindow = lib.CreateWindow
		local v27, v28 = fn13("Xander - 99 Nights", Color3.new(1, 0.25882354, 0.3372549), Color3.new(0.52156866, 0.047058824, 0.12156863))
		local tbl4 = { Title = v27, Author = "Xander", Theme = nowUsingTheme }
		local udim2 = UDim2.new(0, 580, 0, 350)
		local udim22 = UDim2.new(0, 680, 0, 620)

		if not touchEnabled then
			udim2 = udim22
		end

		tbl4.Size = udim2
		tbl4.Folder = "99NightsInTheForest"
		tbl4.SideBarWidth = 180
		tbl4.ScrollBarEnabled = true
		tbl4.Icon = "zap"
		tbl4.BackgroundImageTransparency = 1
		tbl4.Background = nil
		v = createWindow(v26, tbl4)
		v:Tag({ Title = "XANDER", Color = Color3.fromHex("#EF4058"), Radius = 8 })
		v.IsPC = not touchEnabled
		v:SetUIScale(0.9)
		v:SetToggleKey(Enum.KeyCode.RightShift)
		v:EditOpenButton({ Enabled = false })
		UserInputService = game:GetService("UserInputService")
		screenGui = Instance.new("ScreenGui")
		screenGui.Name = "XanderMenuToggle"
		screenGui.ResetOnSpawn = false
		screenGui.IgnoreGuiInset = true
		screenGui.DisplayOrder = 1000
		screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		textButton = Instance.new("TextButton")
		textButton.Name = "XButton"
		textButton.AnchorPoint = Vector2.new(0, 1)
		textButton.Position = UDim2.new(0, 18, 1, -78)

		textButton.Size = UDim2.new(0, 46, 0, 46)
		textButton.BackgroundColor3 = Color3.new(0.039215688, 0.043137256, 0.05882353)
		textButton.BorderSizePixel = 0
		textButton.AutoButtonColor = false
		textButton.Active = true
		textButton.Selectable = false
		textButton.Font = Enum.Font.GothamBlack

		textButton.Text = "X"
		textButton.TextSize = 23
		textButton.TextColor3 = Color3.new(1, 0.2627451, 0.34901962)
		textButton.TextStrokeColor3 = Color3.new(0.28235295, 0.047058824, 0.09019608)

		textButton.TextStrokeTransparency = 0.3
		textButton.ZIndex = 1001
		textButton.Parent = screenGui
		local uiCorner = Instance.new("UICorner")
		uiCorner.CornerRadius = UDim.new(1, 0)
		uiCorner.Parent = textButton
		local uiStroke = Instance.new("UIStroke")
		uiStroke.Color = Color3.new(0.8862745, 0.1882353, 0.27450982)
		uiStroke.Thickness = 1.5
		uiStroke.Transparency = 0.12
		uiStroke.Parent = textButton
		hui = nil

		if type(gethui) == "function" then
			pcall(function()
				hui = gethui()
			end)
		end

		if not hui then
			local function fn14()
				hui = game:GetService("CoreGui")
			end

			pcall(fn14)

			if hui then
				state = 2
			else
				state = 3
			end
		elseif hui then
			state = 2
		else
			state = 3
		end
	elseif state == 2 then
		local xanderMenuToggle = hui:FindFirstChild("XanderMenuToggle")
		local v21, fn12

		if xanderMenuToggle then
			pcall(function()
				xanderMenuToggle:Destroy()
			end)
		end
		v21 = pcall

		fn12 = function()
			screenGui.Parent = hui
		end

		if not v21(fn12) then
			hui = nil
		end

		state = 3
	elseif state == 3 then
		hui = localPlayer:WaitForChild("PlayerGui")
		local xanderMenuToggle = hui:FindFirstChild("XanderMenuToggle")

		if xanderMenuToggle then
			pcall(function()
				xanderMenuToggle:Destroy()
			end)
		end

		screenGui.Parent = hui
		local flag5 = false
		local flag6 = false
		local position = nil
		local position2 = nil
		local v21 = nil

		textButton.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
				if input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
			end

			flag5 = true
			flag6 = false
			position = input.Position
			position2 = textButton.Position

			input.Changed:Connect(function()
				if input.UserInputState ~= Enum.UserInputState.End then
					return
				end
				flag5 = false

				task.delay(0.12, function()
					flag6 = false
				end)
			end)
		end)

		textButton.InputChanged:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseMovement then
				if input.UserInputType == Enum.UserInputType.Touch then
					v21 = input
				end
				return
			end

			v21 = input
		end)

		local connection = UserInputService.InputChanged:Connect(function(input)
			if flag5 then
				if position then
					if position2 then
						if not (input.UserInputType == Enum.UserInputType.MouseMovement) then
							if not (input == v21) then
								return
							end
						end

						local n3 = input.Position - position

						if n3.Magnitude > 5 then
							flag6 = true
						end

						textButton.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n3.X, position2.Y.Scale, position2.Y.Offset + n3.Y)
						return
					end

					return
				end

				return
			end
		end)

		textButton.Activated:Connect(function()
			if flag6 then
				flag6 = false
				return
			end
			v:Toggle()
		end)

		screenGui.Destroying:Connect(function()
			if connection.Connected then
				connection:Disconnect()
				return
			end
		end)

		local v22 = v:Section({ Title = "Home", Icon = "star", Opened = true })
		task.wait(0.02)
		v2 = v22:Tab({ Title = "Discord", Icon = "messages-square" })
		task.wait(0.02)
		v3 = v22:Tab({ Title = "About", Icon = "info" })
		task.wait(0.02)
		v:Divider()
		local v23 = v:Section({ Title = "Features", Icon = "box", Opened = true })
		task.wait(0.02)
		v4 = v23:Tab({ Title = "Main", Icon = "terminal" })
		task.wait(0.02)
		v5 = v23:Tab({ Title = "Bring", Icon = "package-open" })

		task.wait(0.02)
		v6 = v23:Tab({ Title = "Teleport", Icon = "map-pin" })
		task.wait(0.02)
		v7 = v23:Tab({ Title = "Local Player", Icon = "user" })
		task.wait(0.02)
		v8 = v23:Tab({ Title = "Misc", Icon = "sparkles" })
		task.wait(0.02)
		v9 = v23:Tab({ Title = "Tree", Icon = "tree-pine" })
		task.wait(0.02)
		v:Divider()
		v10 = v:Tab({ Title = "Settings", Icon = "settings" })
		task.wait(0.02)
		configManager = v.ConfigManager
		local pendingFlags = v.PendingFlags
		local json, v24, v25, json2

		if pendingFlags then
			v.PendingFlags = pendingFlags
		else
			v.PendingFlags = {}
		end
		json, v24 = fn("WindUI/99NightsInTheForest/autosave-state.json", { enabled = true })
		v25 = v24
		json2, v11 = fn("WindUI/99NightsInTheForest/autoload-state.json", { enabled = false, name = "" })
		flag2 = v25.enabled ~= false
		flag3 = true
		flag4 = false

		if type(configManager) ~= "table" and type(configManager) ~= "userdata" then
			state = 5
		else
			state = 4
		end
	elseif state == 4 then
		if type(configManager.CreateConfig) ~= "function" then
			state = 5
		else
			local autosave = configManager:CreateConfig("__autosave")

			if autosave then
				v12 = autosave

				fn5 = function()
					fn2("WindUI/99NightsInTheForest/autosave-state.json", { enabled = flag2 })
				end

				fn6 = function(arg, arg2)
					local tbl3 = { enabled = arg == true }
					local name

					if arg then
						name = tostring(arg2 or "")
					else
						name = ""
					end

					tbl3.name = name
					v11 = tbl3
					fn2("WindUI/99NightsInTheForest/autoload-state.json", v11)
				end

				state = 6
			else
				state = 5
			end
		end
	elseif state == 5 then
		v12 = nil

		fn5 = function()
			fn2("WindUI/99NightsInTheForest/autosave-state.json", { enabled = flag2 })
		end

		fn6 = function(arg, arg2)
			local tbl3 = { enabled = arg == true }
			local name

			if arg then
				name = tostring(arg2 or "")
			else
				name = ""
			end

			tbl3.name = name
			v11 = tbl3
			fn2("WindUI/99NightsInTheForest/autoload-state.json", v11)
		end

		state = 6
	else
		local v21, n3

		if state == 6 then
			fn7 = function()
				if flag2 then
					if not flag3 then
						if v12 then
							if v.PendingFlags then
								for k, pendingFlag in pairs(v.PendingFlags) do
									v12:Register(k, pendingFlag)
								end
							end

							pcall(function()
								v12:Save()
							end)
						end

						if v.GetFlags then
							if v.GetFlags then
								local ok, result = pcall(function()
									return v:GetFlags()
								end)

								if ok then
									local kind = type(result)

									if kind == "table" then
										kind = function(arg, arg2, arg3)
											if arg2 > 8 then
												return nil, 23330987
											end
											local kind2 = typeof(arg)

											if kind2 ~= "EnumItem" then
												if kind2 ~= "string" then
													if kind2 ~= "number" then
														if kind2 ~= "boolean" then
															if kind2 ~= "table" then
																return nil, 23330987
															end
															local tbl3 = {}

															for k, v22 in pairs(arg) do
																local v23, v24 = kind(v22, arg2 + 1, arg3)

																if v23 ~= nil then
																	tbl3[k] = v23
																end
															end

															return tbl3, 23330987
														end

														return arg, 23330987
													end

													return arg, 23330987
												end

												return arg, 23330987
											end

											return arg.Name, 23330987
										end

										local v22, v23 = kind(result, 0, 301174357)
										fn2("WindUI/99NightsInTheForest/autosave-flags.json", v22)
										return
									end
								end
							end
						end
					end

					return
				end
			end

			fn8 = function()
				local function fn12()
					local function fn13(arg)
						if type(arg) == "string" then
							local match = arg:match("^%s*(.-)%s*$")

							if match then
								if match ~= "" then
									if not match:find("[%/%\\%:%*%?%\"%<%>%|]") then
										return match, 536253525
									end
								end

								return nil, 536253525
							end
						end

						return nil, 536253525
					end

					local function fn14(arg, arg2)
						if arg ~= arg2 then
							if type(arg) == "table" then
								if type(arg2) == "table" then
									for k, v22 in pairs(arg) do
										if arg2[k] ~= v22 then
											return false, 296112530
										end
									end

									for k, v22 in pairs(arg2) do
										if arg[k] ~= v22 then
											return false, 296112530
										end
									end

									return true, 296112530
								end
							end

							if tostring(arg) ~= tostring(arg2) then
								return false, 296112530
							end
							return true, 296112530
						end

						return true, 296112530
					end

					local function fn15(arg2)
						local v22 = arg2

						if v22 then
							if v22.Path then
								local fn16 = readfile

								if not fn16 then
									fn16 = function()
										return nil
									end
								end

								local v23 = fn16(v22.Path)
								if v23 then
									if v23 ~= "" then
										local function fn17()
											return HttpService:JSONDecode(v23)
										end

										local ok, result = pcall(fn17)

										if ok then
											if type(result) == "table" then
												local elements = result.__elements or result
												if type(elements) == "table" then
													if v.PendingFlags then
														for k, pendingFlag in pairs(v.PendingFlags) do
															v22:Register(k, pendingFlag)
														end
													end

													local n12 = 0
													local exitTo4 = nil
													local v24, v25, type_, value, v26, v27, fn18, pendingFlags

													for k, element in pairs(elements) do
														local value2, type_2, n13

														if v22.Elements then
															v24 = v22.Elements[k]

															if v24 then
																v25 = v24

																if type(element) == "table" then
																	value2 = element.value
																	type_ = element.__type
																	type_2 = type_ or v25.__type
																	value = v25.Value

																	if type_2 == "Slider" then
																		if type(value) == "table" then
																			if value.Default ~= nil then
																				value = value.Default
																			end
																		end
																	end

																	v26, v27 = fn14(value, value2)

																	if not v26 then
																		fn18 = function()
																			if type_2 == "Dropdown" then
																				if v25.Select then
																					v25:Select(value2)
																					return
																				end
																			end

																			if v25.Set then
																				local v28 = v25
																				local set = v25.Set
																				local num

																				if type_2 ~= "Slider" then
																					num = value2
																				else
																					num = tonumber(value2)

																					if not num then
																						num = value2
																						set(v28, num)
																						return
																					end
																				end

																				set(v28, num)
																				return
																			end
																		end

																		pcall(fn18)
																		n12 += 1

																		if n12 % 6 == 0 then
																			RunService.Heartbeat:Wait()
																		end
																	end
																end
															else
																pendingFlags = v.PendingFlags

																if pendingFlags then
																	v25 = v.PendingFlags[k]
																	if v25 then
																		exitTo4 = 1
																		break
																	end
																else
																	v25 = pendingFlags
																end
															end
														else
															pendingFlags = v.PendingFlags

															if pendingFlags then
																v25 = v.PendingFlags[k]

																if v25 then
																	if type(element) == "table" then
																		value2 = element.value
																		type_ = element.__type
																		type_2 = type_ or v25.__type
																		value = v25.Value

																		if type_2 == "Slider" then
																			if type(value) == "table" then
																				if value.Default ~= nil then
																					value = value.Default
																				end
																			end
																		end

																		v26, v27 = fn14(value, value2)

																		if not v26 then
																			fn18 = function()
																				if type_2 == "Dropdown" then
																					if v25.Select then
																						v25:Select(value2)
																						return
																					end
																				end

																				if v25.Set then
																					local v28 = v25
																					local set = v25.Set
																					local num

																					if type_2 ~= "Slider" then
																						num = value2
																					else
																						num = tonumber(value2)

																						if not num then
																							num = value2
																							set(v28, num)
																							return
																						end
																					end

																					set(v28, num)
																					return
																				end
																			end

																			pcall(fn18)
																			n12 += 1

																			if n12 % 6 == 0 then
																				RunService.Heartbeat:Wait()
																			end
																		end
																	end
																end
															else
																v25 = pendingFlags
															end
														end
													end

													local custom

													if exitTo4 == 1 then
														while true do
															if type(u32) == "table" then
																local value2 = u32.value
																type_ = u32.__type
																local type_2 = type_ or v25.__type
																value = v25.Value

																if type_2 == "Slider" then
																	if type(value) == "table" then
																		if value.Default ~= nil then
																			value = value.Default
																		end
																	end
																end

																v26, v27 = fn14(value, value2)

																if v26 then
																	local exitTo = nil

																	for k, element in pairs(elements) do
																		local value3, type_3, n13

																		if v22.Elements then
																			v24 = v22.Elements[k]

																			if v24 then
																				v25 = v24

																				if type(element) == "table" then
																					value3 = element.value
																					type_ = element.__type
																					type_3 = type_ or v25.__type
																					value = v25.Value

																					if type_3 == "Slider" then
																						if type(value) == "table" then
																							if value.Default ~= nil then
																								value = value.Default
																							end
																						end
																					end

																					v26, v27 = fn14(value, value3)

																					if not v26 then
																						fn18 = function()
																							if type_3 == "Dropdown" then
																								if v25.Select then
																									v25:Select(value3)
																									return
																								end
																							end

																							if v25.Set then
																								local v28 = v25
																								local set = v25.Set
																								local num

																								if type_3 ~= "Slider" then
																									num = value3
																								else
																									num = tonumber(value3)

																									if not num then
																										num = value3
																										set(v28, num)
																										return
																									end
																								end

																								set(v28, num)
																								return
																							end
																						end

																						pcall(fn18)
																						n12 += 1

																						if n12 % 6 == 0 then
																							RunService.Heartbeat:Wait()
																						end
																					end
																				end
																			else
																				pendingFlags = v.PendingFlags

																				if pendingFlags then
																					v25 = v.PendingFlags[k]
																					if v25 then
																						exitTo = 1
																						break
																					end
																				else
																					v25 = pendingFlags
																				end
																			end
																		else
																			pendingFlags = v.PendingFlags

																			if pendingFlags then
																				v25 = v.PendingFlags[k]

																				if v25 then
																					if type(element) == "table" then
																						value3 = element.value
																						type_ = element.__type
																						type_3 = type_ or v25.__type
																						value = v25.Value

																						if type_3 == "Slider" then
																							if type(value) == "table" then
																								if value.Default ~= nil then
																									value = value.Default
																								end
																							end
																						end

																						v26, v27 = fn14(value, value3)

																						if not v26 then
																							fn18 = function()
																								if type_3 == "Dropdown" then
																									if v25.Select then
																										v25:Select(value3)
																										return
																									end
																								end

																								if v25.Set then
																									local v28 = v25
																									local set = v25.Set
																									local num

																									if type_3 ~= "Slider" then
																										num = value3
																									else
																										num = tonumber(value3)

																										if not num then
																											num = value3
																											set(v28, num)
																											return
																										end
																									end

																									set(v28, num)
																									return
																								end
																							end

																							pcall(fn18)
																							n12 += 1

																							if n12 % 6 == 0 then
																								RunService.Heartbeat:Wait()
																							end
																						end
																					end
																				end
																			else
																				v25 = pendingFlags
																			end
																		end
																	end

																	if exitTo ~= 1 then
																		break
																	end
																else
																	fn18 = function()
																		if type_2 == "Dropdown" then
																			if v25.Select then
																				v25:Select(value2)
																				return
																			end
																		end

																		if v25.Set then
																			local v28 = v25
																			local set = v25.Set
																			local num

																			if type_2 ~= "Slider" then
																				num = value2
																			else
																				num = tonumber(value2)

																				if not num then
																					num = value2
																					set(v28, num)
																					return
																				end
																			end

																			set(v28, num)
																			return
																		end
																	end

																	pcall(fn18)
																	n12 += 1

																	if n12 % 6 == 0 then
																		RunService.Heartbeat:Wait()
																	end

																	local exitTo2 = nil

																	for k, element in pairs(elements) do
																		local value3, type_3, n14

																		if v22.Elements then
																			v24 = v22.Elements[k]

																			if v24 then
																				v25 = v24

																				if type(element) == "table" then
																					value3 = element.value
																					type_ = element.__type
																					type_3 = type_ or v25.__type
																					value = v25.Value

																					if type_3 == "Slider" then
																						if type(value) == "table" then
																							if value.Default ~= nil then
																								value = value.Default
																							end
																						end
																					end

																					v26, v27 = fn14(value, value3)

																					if not v26 then
																						fn18 = function()
																							if type_3 == "Dropdown" then
																								if v25.Select then
																									v25:Select(value3)
																									return
																								end
																							end

																							if v25.Set then
																								local v28 = v25
																								local set = v25.Set
																								local num

																								if type_3 ~= "Slider" then
																									num = value3
																								else
																									num = tonumber(value3)

																									if not num then
																										num = value3
																										set(v28, num)
																										return
																									end
																								end

																								set(v28, num)
																								return
																							end
																						end

																						pcall(fn18)
																						n12 += 1

																						if n12 % 6 == 0 then
																							RunService.Heartbeat:Wait()
																						end
																					end
																				end
																			else
																				pendingFlags = v.PendingFlags

																				if pendingFlags then
																					v25 = v.PendingFlags[k]
																					if v25 then
																						exitTo2 = 1
																						break
																					end
																				else
																					v25 = pendingFlags
																				end
																			end
																		else
																			pendingFlags = v.PendingFlags

																			if pendingFlags then
																				v25 = v.PendingFlags[k]

																				if v25 then
																					if type(element) == "table" then
																						value3 = element.value
																						type_ = element.__type
																						type_3 = type_ or v25.__type
																						value = v25.Value

																						if type_3 == "Slider" then
																							if type(value) == "table" then
																								if value.Default ~= nil then
																									value = value.Default
																								end
																							end
																						end

																						v26, v27 = fn14(value, value3)

																						if not v26 then
																							fn18 = function()
																								if type_3 == "Dropdown" then
																									if v25.Select then
																										v25:Select(value3)
																										return
																									end
																								end

																								if v25.Set then
																									local v28 = v25
																									local set = v25.Set
																									local num

																									if type_3 ~= "Slider" then
																										num = value3
																									else
																										num = tonumber(value3)

																										if not num then
																											num = value3
																											set(v28, num)
																											return
																										end
																									end

																									set(v28, num)
																									return
																								end
																							end

																							pcall(fn18)
																							n12 += 1

																							if n12 % 6 == 0 then
																								RunService.Heartbeat:Wait()
																							end
																						end
																					end
																				end
																			else
																				v25 = pendingFlags
																			end
																		end
																	end

																	if exitTo2 ~= 1 then
																		break
																	end
																end
															else
																local exitTo3 = nil

																for k, element in pairs(elements) do
																	local value2, type_2, n13

																	if v22.Elements then
																		v24 = v22.Elements[k]

																		if v24 then
																			v25 = v24

																			if type(element) == "table" then
																				value2 = element.value
																				type_ = element.__type
																				type_2 = type_ or v25.__type
																				value = v25.Value

																				if type_2 == "Slider" then
																					if type(value) == "table" then
																						if value.Default ~= nil then
																							value = value.Default
																						end
																					end
																				end

																				v26, v27 = fn14(value, value2)

																				if not v26 then
																					fn18 = function()
																						if type_2 == "Dropdown" then
																							if v25.Select then
																								v25:Select(value2)
																								return
																							end
																						end

																						if v25.Set then
																							local v28 = v25
																							local set = v25.Set
																							local num

																							if type_2 ~= "Slider" then
																								num = value2
																							else
																								num = tonumber(value2)

																								if not num then
																									num = value2
																									set(v28, num)
																									return
																								end
																							end

																							set(v28, num)
																							return
																						end
																					end

																					pcall(fn18)
																					n12 += 1

																					if n12 % 6 == 0 then
																						RunService.Heartbeat:Wait()
																					end
																				end
																			end
																		else
																			pendingFlags = v.PendingFlags

																			if pendingFlags then
																				v25 = v.PendingFlags[k]
																				if v25 then
																					exitTo3 = 1
																					break
																				end
																			else
																				v25 = pendingFlags
																			end
																		end
																	else
																		pendingFlags = v.PendingFlags

																		if pendingFlags then
																			v25 = v.PendingFlags[k]

																			if v25 then
																				if type(element) == "table" then
																					value2 = element.value
																					type_ = element.__type
																					type_2 = type_ or v25.__type
																					value = v25.Value

																					if type_2 == "Slider" then
																						if type(value) == "table" then
																							if value.Default ~= nil then
																								value = value.Default
																							end
																						end
																					end

																					v26, v27 = fn14(value, value2)

																					if not v26 then
																						fn18 = function()
																							if type_2 == "Dropdown" then
																								if v25.Select then
																									v25:Select(value2)
																									return
																								end
																							end

																							if v25.Set then
																								local v28 = v25
																								local set = v25.Set
																								local num

																								if type_2 ~= "Slider" then
																									num = value2
																								else
																									num = tonumber(value2)

																									if not num then
																										num = value2
																										set(v28, num)
																										return
																									end
																								end

																								set(v28, num)
																								return
																							end
																						end

																						pcall(fn18)
																						n12 += 1

																						if n12 % 6 == 0 then
																							RunService.Heartbeat:Wait()
																						end
																					end
																				end
																			end
																		else
																			v25 = pendingFlags
																		end
																	end
																end

																if exitTo3 == 1 then
																	continue
																end
																break
															end
														end
													end
													custom = result.__custom or {}

													v22.CustomData = custom
													return true
												end
											end
										end

										return false
									end

									return false
								end
							end

							return false
						end

						return false
					end

					task.wait(0.1)
					flag3 = true

					if v.PendingFlags then
						if v12 then
							for k, pendingFlag in pairs(v.PendingFlags) do
								v12:Register(k, pendingFlag)
							end
						end
					end

					local v22, v23, v24

					if flag2 then
						if v12 then
							if isfile then
								if v12.Path then
									if isfile(v12.Path) then
										if fn15(v12) then
											fn4("Config", "Auto save restored", "check", 3)
										elseif configManager then
											if v11.enabled then
												v22, v23 = fn13(v11.name)

												if v22 then
													selectedConfigName = v11.name
													v24 = configManager:CreateConfig(v11.name)

													if fn15(v24) then
														fn4("Config", "Auto loaded: " .. v11.name, "check", 3)
													end
												end
											end
										end
									elseif configManager then
										if v11.enabled then
											v22, v23 = fn13(v11.name)

											if v22 then
												selectedConfigName = v11.name
												v24 = configManager:CreateConfig(v11.name)

												if fn15(v24) then
													fn4("Config", "Auto loaded: " .. v11.name, "check", 3)
												end
											end
										end
									end
								elseif configManager then
									if v11.enabled then
										v22, v23 = fn13(v11.name)

										if v22 then
											selectedConfigName = v11.name
											v24 = configManager:CreateConfig(v11.name)

											if fn15(v24) then
												fn4("Config", "Auto loaded: " .. v11.name, "check", 3)
											end
										end
									end
								end
							elseif configManager then
								if v11.enabled then
									v22, v23 = fn13(v11.name)

									if v22 then
										selectedConfigName = v11.name
										v24 = configManager:CreateConfig(v11.name)

										if fn15(v24) then
											fn4("Config", "Auto loaded: " .. v11.name, "check", 3)
										end
									end
								end
							end
						elseif configManager then
							if v11.enabled then
								v22, v23 = fn13(v11.name)

								if v22 then
									selectedConfigName = v11.name
									v24 = configManager:CreateConfig(v11.name)

									if fn15(v24) then
										fn4("Config", "Auto loaded: " .. v11.name, "check", 3)
									end
								end
							end
						end
					elseif configManager then
						if v11.enabled then
							v22, v23 = fn13(v11.name)

							if v22 then
								selectedConfigName = v11.name
								v24 = configManager:CreateConfig(v11.name)

								if fn15(v24) then
									fn4("Config", "Auto loaded: " .. v11.name, "check", 3)
								end
							end
						end
					end

					RunService.Heartbeat:Wait()
					flag3 = false
				end

				task.spawn(fn12)
			end

			fn9 = function()
				if flag2 then
					if not flag4 then
						flag4 = true

						task.delay(0.75, function()
							flag4 = false
							fn7()
						end)
					end

					return
				end
			end

			do
				local function fn12(arg)
					local tbl3 = {}
					local v22 = pairs
					arg = arg or {}

					for k, v23 in v22(arg) do
						tbl3[k] = v23
					end

					return tbl3
				end

				local function fn13(arg)
					local str = tostring(arg or "Control"):gsub("[^%w]+", "_"):gsub("^_+", ""):gsub("_+$", "")

					if str ~= "" then
						if str then
							return str
						end
					end

					return "Control"
				end

				local function fn14(arg)
					if type(arg) == "table" then
						local value = arg.Value
						if value then
							return value
						end
						local title = arg.Title
						if title then
							return title
						end
					end

					return arg
				end

				local function fn15(arg)
					local tbl3 = {}
					local v22 = ipairs
					arg = arg or {}

					for _, v23 in v22(arg) do
						table.insert(tbl3, v23)
					end

					return tbl3
				end

				local function fn16(arg)
					local tbl3 = { "Select All" }
					local v22 = ipairs
					arg = arg or {}

					for _, v23 in v22(arg) do
						local v24 = fn14(v23)

						if v24 then
							if v24 ~= "Select All" then
								table.insert(tbl3, v23)
							end
						end
					end

					return tbl3
				end

				local function fn17(arg)
					local v22 = pairs
					arg = arg or {}

					for k, v23 in v22(arg) do
						local flag5

						if type(k) == "number" then
							flag5 = fn14(v23)

							if not flag5 then
								flag5 = v23 == true

								if flag5 then
									flag5 = k

									if flag5 then
										if flag5 == "Select All" then
											return true
										end
									end

									continue
								end

								if not flag5 then
									continue
								end
							end
						else
							flag5 = v23 == true

							if flag5 then
								flag5 = k

								if flag5 then
									if flag5 == "Select All" then
										return true
									end
								end

								continue
							end

							if not flag5 then
								continue
							end
						end

						if flag5 ~= "Select All" then
							continue
						end
						return true
					end

					return false
				end

				local function fn18(arg, arg2)
					if fn17(arg) then
						local tbl3 = {}
						local v22 = ipairs
						arg2 = arg2 or {}

						for _, v23 in v22(arg2) do
							local flag5 = type(v23) == "table" and v23.Locked == true
							local flag6 = type(v23) == "table" and v23.Type == "Divider"
							local v24 = fn14(v23)

							if not flag5 then
								if not flag6 then
									if v24 ~= nil then
										if v24 ~= "Select All" then
											table.insert(tbl3, v24)
										end
									end
								end
							end
						end

						return tbl3
					end

					return arg
				end

				fn10 = function(arg, arg2)
					if arg then
						if not arg.__XanderConfigTracked then
							arg.__XanderConfigTracked = true

							for _, v22 in ipairs({ "Toggle", "Dropdown", "Slider", "Input", "Colorpicker", "Keybind" }) do
								local v23 = arg[v22]

								if v23 then
									arg[v22] = function(arg3, arg4, ...)
										local v24 = arg3
										local v25 = arg4

										if type(v25) == "table" then
											v25 = fn12(v25)
										end

										if type(v25) == "table" then
											if not v25.Flag then
												if arg2 then
													v25.Flag = arg2 .. "_" .. v22 .. "_" .. fn13(v25.Title)
												end
											end
										end

										local v26 = nil
										local v27

										if v22 ~= "Dropdown" then
											v27 = v26
										else
											local v28 = nil

											if type(v25) ~= "table" then
												v27 = v28
											else
												v27 = nil

												if v25.Multi then
													local v29 = fn15(v25.Values)
													v25.Values = fn16(v29)
													v27 = v29
												end
											end
										end

										local callback2

										if type(v25) ~= "table" then
											callback2 = nil
										else
											callback2 = v25.Callback or nil
										end

										if type(callback2) == "function" then
											local function callback3(arg5, ...)
												if not flag3 then
													fn9()
												end

												local v28

												if v27 then
													v28 = fn18(arg5, v27)
												else
													v28 = arg5
												end

												local v29 = table.pack(callback2(v28, ...))
												return table.unpack(v29, 1, v29.n)
											end

											v25.Callback = callback3
										end

										local v28 = table.pack(...)
										local v29 = v23
										v28.n = 3 + v28.n - 1
										table.move(v28, 1, v28.n, 3, v28)
										v28[1] = v24
										v28[2] = v25
										local v30 = v29(table.unpack(v28, 1, v28.n))

										if v30 then
											local refresh, n9, refresh2

											if type(v25) ~= "table" then
												if v27 then
													if v30.Refresh then
														refresh = v30.Refresh

														refresh2 = function(arg5, arg6)
															v27 = fn15(arg6)
															local v31 = fn16(v27)
															return refresh(arg5, v31)
														end

														v30.Refresh = refresh2
														return v30
													end
												end
											elseif v25.Flag then
												local v31 = v
												v31.PendingFlags = v31.PendingFlags or {}
												v.PendingFlags[v25.Flag] = v30

												if v12 then
													v12:Register(v25.Flag, v30)
												end
												if v27 then
													if v30.Refresh then
														refresh = v30.Refresh

														refresh2 = function(arg5, arg6)
															v27 = fn15(arg6)
															local v32 = fn16(v27)
															return refresh(arg5, v32)
														end

														v30.Refresh = refresh2
														return v30
													end
												end
											elseif v27 then
												if v30.Refresh then
													refresh = v30.Refresh

													refresh2 = function(arg5, arg6)
														v27 = fn15(arg6)
														local v31 = fn16(v27)
														return refresh(arg5, v31)
													end

													v30.Refresh = refresh2
													return v30
												end
											end
										end

										return v30
									end
								end
							end

							for _, v22 in ipairs({ "Button", "Paragraph", "Divider", "Space" }) do
								local v23 = arg[v22]

								if v23 then
									arg[v22] = function(arg3, arg4, ...)
										local v24 = table.pack(...)
										local v25 = v23
										v24.n = 3 + v24.n - 1
										table.move(v24, 1, v24.n, 3, v24)
										v24[1] = arg3
										v24[2] = arg4
										return v25(table.unpack(v24, 1, v24.n))
									end
								end
							end

							return arg
						end
					end

					return arg
				end

				local function fn19(arg, arg3)
					if arg then
						if not arg.__XanderTabTracked then
							arg.__XanderTabTracked = true
							local section = arg.Section

							if section then
								local function section2(arg4, arg5, ...)
									local str

									if type(arg5) ~= "table" then
										str = "Section"
									else
										str = arg5.ConfigFlagKey or (arg5.Title or "Section")
									end

									if type(arg5) == "table" then
										arg5 = fn12(arg5)
									end

									if type(arg5) == "table" then
										arg5.ConfigFlagKey = nil
									end

									local v22 = fn10
									local v23 = table.pack(...)
									local v24 = section
									v23.n = 3 + v23.n - 1
									table.move(v23, 1, v23.n, 3, v23)
									v23[1] = arg4
									v23[2] = arg5
									local v25 = v24(table.unpack(v23, 1, v23.n))
									local str2

									if arg3 then
										str2 = arg3 .. "_" .. fn13(str) or nil
									else
										str2 = nil
										return (v22(v25, str2))
									end

									return (v22(v25, str2))
								end

								arg.Section = section2
							end

							for _, v22 in ipairs({
								"Toggle",
								"Dropdown",
								"Slider",
								"Input",
								"Colorpicker",
								"Keybind",
								"Button",
								"Paragraph",
								"Divider",
								"Space",
							}) do
								local v23 = arg[v22]

								if v23 then
									local function fn20(arg4, arg5, ...)
										local v24 = table.pack(...)
										local v25 = v23
										v24.n = 3 + v24.n - 1
										table.move(v24, 1, v24.n, 3, v24)
										v24[1] = arg4
										v24[2] = arg5
										return v25(table.unpack(v24, 1, v24.n))
									end

									arg[v22] = fn20
								end
							end
						end

						return
					end
				end

				fn19(v2, "Discord")
				fn19(v3, "About")
				fn19(v4, "Main")
				fn19(v5, "Bring")
				fn19(v6, "Teleport")
				fn19(v7, "LocalPlayer")
				fn19(v8, "Misc")
				fn19(v9, "Tree")
				fn19(v10, "Settings")
			end

			local v22
			v22 = ProximityPromptService
			v13 = fn3
			v14 = v2
			v15 = v3
			v16 = v10
			v17 = fn5
			v18 = fn6
			local v23
			v23 = Workspace
			local items
			local items2 = v23:WaitForChild("Items", 5)

			if items2 then
				items = items2
			else
				items = v23:FindFirstChild("Items") or v23
			end

			local connection, m_1, i_1

			do
				local tbl3 = {}
				connection = nil
				local v24, v25, v26 = pairs(lib:GetThemes())

				i_1 = geniter({}, v24, v25, v26)

				for k in v24, v25, v26 do
					table.insert(tbl3, k)
				end
			end

			local fn12

			fn12 = function(arg)
				local v24 = arg

				if #v24 ~= 0 then
					local cFrame = (localPlayer.Character or localPlayer.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart").CFrame

					if _G.ItemToPos == "Campfire" then
						cFrame = CFrame.new(0, 18, 0)
					elseif _G.ItemToPos == "Scrapper" then
						local scrapper = v23.Map.Campground:FindFirstChild("Scrapper")

						if scrapper then
							local basePart = scrapper:FindFirstChildWhichIsA("BasePart")

							if basePart then
								cFrame = basePart.CFrame + Vector3.new(0, 15, 0)
							end
						end
					end

					local requestStartDraggingItem = ReplicatedStorage.RemoteEvents.RequestStartDraggingItem
					local stopDraggingItem = ReplicatedStorage.RemoteEvents.StopDraggingItem

					for _, child in ipairs(items:GetChildren()) do
						if child:IsA("Model") then
							if child.PrimaryPart then
								local v25 = string

								if not v25.find(v25.lower(child.Name), "chest", 1, true) then
									if table.find(v24, child.Name) then
										local primaryPart = child.PrimaryPart

										local function fn13()
											requestStartDraggingItem:FireServer(child)
										end

										pcall(fn13)
										child:PivotTo(cFrame + Vector3.new(0, 2, 0))
										primaryPart.AssemblyLinearVelocity = Vector3.new(0, -25, 0)

										local function fn14()
											stopDraggingItem:FireServer(child)
										end

										pcall(fn14)
									end
								end
							end
						end
					end

					return
				end
			end

			local fn13

			fn13 = function(arg)
				local v24 = arg
				if #v24 == 0 then
					return
				end
				local cFrame = (localPlayer.Character or localPlayer.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart").CFrame

				if _G.ItemToPos ~= "Campfire" then
					if _G.ItemToPos == "Scrapper" then
						local scrapper = v23.Map.Campground:FindFirstChild("Scrapper")

						if scrapper then
							local basePart = scrapper:FindFirstChildWhichIsA("BasePart")

							if basePart then
								cFrame = basePart.CFrame + Vector3.new(0, 15, 0)
							end
						end
					end
				else
					cFrame = CFrame.new(0, 18, 0)
				end

				local requestStartDraggingItem = ReplicatedStorage.RemoteEvents.RequestStartDraggingItem

				local stopDraggingItem = ReplicatedStorage.RemoteEvents.StopDraggingItem

				for _, child in ipairs(items:GetChildren()) do
					if child:IsA("Model") then
						if child.PrimaryPart then
							local v25 = string

							if not v25.find(v25.lower(child.Name), "chest", 1, true) then
								if table.find(v24, child.Name) then
									local primaryPart = child.PrimaryPart

									local function fn14()
										requestStartDraggingItem:FireServer(child)
									end

									pcall(fn14)
									child:PivotTo(cFrame + Vector3.new(0, 2, 0))
									primaryPart.AssemblyLinearVelocity = Vector3.new(0, -25, 0)

									local function fn15()
										stopDraggingItem:FireServer(child)
									end

									pcall(fn15)
									task.wait(0.05)
								end
							end
						end
					end
				end
			end

			local localPlayer2
			localPlayer2 = game.Players.LocalPlayer

			if not localPlayer2.Character then
				localPlayer2.CharacterAdded:Wait()
			end

			remoteEvents = game.ReplicatedStorage:WaitForChild("RemoteEvents", 5)

			local inventory
			inventory = localPlayer2:WaitForChild("Inventory", 5)
			local characters
			characters = workspace:WaitForChild("Characters", 5)
			local v24 = _G
			v24.KillAura = false
			v24.KillAuraRange = 100
			v24.GunAura = false
			v24.GunAuraRange = 150
			v24.ChopAura = false
			v24.ChopAuraRange = 100
			v24.ChopTreeType = {}
			v4:Space()
			local v25

			v25 = v4:Section({
				Title = "Combat Aura",
				ConfigFlagKey = "Kill Aura",
				Icon = "swords",
				Box = true,
				BoxBorder = true,
				Opened = true,
			})

			do
				local overlapParams = OverlapParams.new()

				overlapParams.FilterType = Enum.RaycastFilterType.Include
				overlapParams.FilterDescendantsInstances = { characters }
				overlapParams.MaxParts = 0
				local genv2 = getgenv()
				local Client = require(localPlayer2.PlayerScripts:WaitForChild("Client"))

				local tbl3 = {
					["Lost Child"] = true,
					Pelt = true,
					Deer = true,
					PeltTrader = true,
					Ram = true,
					Owl = true,
				}

				local function fn14(arg)
					for k in pairs(tbl3) do
						if string.find(arg, k, 1, true) then
							return true
						end
					end

					return false
				end

				local function fn15(arg)
					local model = arg:FindFirstAncestorOfClass("Model")

					if model then
						while model.Parent ~= characters do
							local parent = model.Parent

							if parent then
								if parent:IsA("Model") then
									model = parent
									continue
								else
									model = parent:FindFirstAncestorOfClass("Model")
									if model then
										continue
									end
								end
							else
								model = parent
								break
							end

							break
						end
					end

					return model
				end

				local function fn16(arg)
					local parent = arg

					if parent then
						local attribute

						while true do
							if parent ~= v23 then
								if parent:IsA("Model") then
									attribute = parent:GetAttribute("Resource")
									if attribute == "IceBlock" then
										break
									end

									if attribute == "MeteorNode" then
										return parent, attribute
									end
								end

								parent = parent.Parent
								if parent then
									continue
								end
							end
							return fn15(arg), nil
						end

						return parent, attribute
					end

					return fn15(arg), nil
				end

				v25:Toggle({
					Title = "Kill Aura",
					Default = false,
					Callback = function(killAura)
						_G.KillAura = killAura
						genv2.__FN99KillAuraRunId = (genv2.__FN99KillAuraRunId or 0) + 1
						local fN99KillAuraRunId = genv2.__FN99KillAuraRunId

						if killAura then
							task.spawn(function()
								while true do
									if not _G.KillAura or genv2.__FN99KillAuraRunId ~= fN99KillAuraRunId then
										return
									end
									local character = localPlayer2.Character
									local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

									while true do
										if not humanoidRootPart then
											task.wait(0.15)

											while true do
												if _G.KillAura and genv2.__FN99KillAuraRunId == fN99KillAuraRunId then
													character = localPlayer2.Character

													if character then
														break
													else
														task.wait(0.15)
													end
												else
													return
												end
											end

											humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
										else
											local v26, v27, v28 = ipairs(character:GetChildren())
											local i_1 = geniter({}, v26, v27, v28)
											local v29 = nil

											for _, v30 in v26, v27, v28 do
												if v30:IsA("Model") and v30:GetAttribute("WeaponDamage") then
													v29 = v30
													break
												else
													v29 = nil
												end
											end

											if v29 then
												local attribute = v29:GetAttribute("WeaponDamage")
												local v30 = nil
												local v31, v32, v33 = ipairs(inventory:GetChildren())
												i_1 = geniter({}, v31, v32, v33)

												for _, v34 in v31, v32, v33 do
													if v34:IsA("Model") then
														if v34:GetAttribute("WeaponDamage") == attribute then
															if v34:GetAttribute("Owner") then
																v30 = v34
																break
															end
														end
													end
												end

												if not v30 then
													task.wait(0.12)

													while true do
														if _G.KillAura and genv2.__FN99KillAuraRunId == fN99KillAuraRunId then
															character = localPlayer2.Character

															if character then
																break
															else
																task.wait(0.15)
															end
														else
															return
														end
													end

													humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
												else
													local filterDescendantsInstances = { characters }

													if v23:FindFirstChild("Map") then
														local landmarks = v23.Map:FindFirstChild("Landmarks")

														if landmarks then
															filterDescendantsInstances[#filterDescendantsInstances + 1] = landmarks
														end
													end

													overlapParams.FilterDescendantsInstances = filterDescendantsInstances
													local tbl4 = {}
													local tbl5 = {}
													local now = os.clock()
													local v34, v35, v36 = ipairs(v23:GetPartBoundsInRadius(humanoidRootPart.Position, tonumber(_G.KillAuraRange) or 100, overlapParams))
													i_1 = geniter({}, v34, v35, v36)

													for _, v37 in v34, v35, v36 do
														local v38, v39 = fn16(v37)
														local flag5 = v39 ~= nil

														if v38 then
															if not tbl5[v38] then
																local n9

																if flag5 then
																	tbl5[v38] = true
																	n9 = #tbl4 + 1
																	tbl4[n9] = { Object = v38, Resource = v39 }
																elseif v38:FindFirstChild("HumanoidRootPart") then
																	if not fn14(v38.Name) then
																		tbl5[v38] = true
																		n9 = #tbl4 + 1
																		tbl4[n9] = { Object = v38, Resource = v39 }
																	end
																end
															end
														end

														if os.clock() - now >= 0.002 then
															task.wait()
															now = os.clock()
														end
													end

													task.wait(0.05)
													break
												end
											else
												task.wait(0.12)

												while true do
													if _G.KillAura and genv2.__FN99KillAuraRunId == fN99KillAuraRunId then
														character = localPlayer2.Character

														if character then
															break
														else
															task.wait(0.15)
														end
													else
														return
													end
												end

												humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
											end
										end
									end
								end
							end)

							return
						end
					end,
				})
			end

			v25:Slider({
				Title = "Kill Aura Range",
				Step = 1,
				Value = { Min = 0, Max = 150, Default = 100 },
				Callback = function(arg)
					_G.KillAuraRange = tonumber(arg)
				end,
			})

			do
				local genv2 = getgenv()
				local fN99LiveGunAuraVersion = genv2.__FN99LiveGunAuraVersion
				local fN99GunReloadFixVersion

				if fN99LiveGunAuraVersion then
					genv2.__FN99LiveGunAuraVersion = fN99LiveGunAuraVersion + 1
				else
					genv2.__FN99LiveGunAuraVersion = 0 + 1
				end
				fN99GunReloadFixVersion = genv2.__FN99GunReloadFixVersion or 0

				genv2.__FN99GunReloadFixVersion = fN99GunReloadFixVersion + 1
			end

			do
				local Client = require(localPlayer2.PlayerScripts:WaitForChild("Client"))
				local n7 = 0
				local overlapParams = OverlapParams.new()
				local v26 = nil
				overlapParams.FilterType = Enum.RaycastFilterType.Include
				overlapParams.FilterDescendantsInstances = { characters }
				overlapParams.MaxParts = 0

				local function fn14(arg, arg2, arg3)
					if type(arg) ~= "table" then
						return false
					end

					if not arg3 then
						if rawget(arg, "Equipped") ~= true then
							return false
						end
					end

					local character = localPlayer2.Character
					local value = rawget(arg, "RealModel")
					local value2 = rawget(arg, "Model")
					local flag5 = typeof(value) == "Instance"

					if flag5 then
						flag5 = value == arg2

						if flag5 then
							flag5 = value:IsDescendantOf(localPlayer2)

							if flag5 then
								flag5 = value:GetAttribute("ToolName") == "Firearm"

								if flag5 then
									flag5 = typeof(value2) == "Instance"

									if flag5 then
										flag5 = typeof(character) == "Instance"

										if flag5 then
											flag5 = value2:IsDescendantOf(character)
											if flag5 then
												return value2:FindFirstChild("Barrel", true) ~= nil
											end
										end
									end
								end
							end
						end
					end

					return flag5
				end

				local function fn15()
					local v27 = Client.InventoryHandler.GetCurrentlyEquipped()
					if typeof(v27) ~= "Instance" or v27:GetAttribute("ToolName") ~= "Firearm" then
						v26 = nil
						return nil
					end
					local v28 = Client.InventoryHandler.GetCurrentlyEquippedClass()

					local value

					if type(v28) ~= "table" then
						value = nil
					else
						value = rawget(v28, "Tool") or nil
					end

					if fn14(value, v27, true) then
						v26 = value
						return value
					end

					if fn14(v26, v27, false) then
						return v26
					end
					v26 = nil
					if not (os.clock() - n7 < 1) then
						n7 = os.clock()
						if type(getgc) == "function" then
							local ok, result = pcall(getgc, true)

							if ok then
								if type(result) == "table" then
									for _, v29 in ipairs(result) do
										if fn14(v29, v27, false) then
											local v30 = getmetatable(v29)
											if type(rawget(v29, "Reload") or type(v30) == "table" and rawget(v30, "Reload")) ~= "function" then
												continue
											end
											v26 = v29
											return v29
										end
									end

									return nil
								end
							end
						end
					end

					return nil
				end

				local function fn16(arg)
					local state = 1
					local v27, n8, tbl3, v28, v29, __fit78, __fis78, __fic78, model

					while true do
						if state == 1 then
							v27 = arg
							n8 = tonumber(_G.GunAuraRange) or 150
							tbl3 = {}
							overlapParams.FilterDescendantsInstances = { characters }
							v28 = nil
							v29 = nil
							__fit78, __fis78, __fic78 = ipairs(v23:GetPartBoundsInRadius(v27, n8, overlapParams))
							state = 2
						elseif state == 2 then
							local v30, v31 = __fit78(__fis78, __fic78)
							__fic78 = v30

							if v30 == nil then
								return v29, v28, n8
							else
								model = v31:FindFirstAncestorOfClass("Model")

								if model then
									if model.Parent ~= characters then
										state = 3
									else
										state = 4
									end
								else
									state = 2
								end
							end
						elseif state == 3 then
							local parent = model.Parent

							if parent then
								if parent:IsA("Model") then
									model = parent

									if model.Parent ~= characters then
										state = 3
									else
										state = 4
									end
								else
									model = parent:FindFirstAncestorOfClass("Model")

									if model then
										if model.Parent ~= characters then
											state = 3
										else
											state = 4
										end
									else
										state = 2
									end
								end
							else
								model = parent
								state = 2
							end
						elseif state == 4 then
							if not tbl3[model] then
								tbl3[model] = true

								if model:IsA("Model") then
									if model:HasTag("NPC") then
										if not model:GetAttribute("NotAttackable") then
											if not model:GetAttribute("NotDamageable") then
												if not model:GetAttribute("Destroyed") then
													if not model:GetAttribute("Dead") then
														if not model:GetAttribute("Lost") then
															if not model:GetAttribute("CanBeBagged") then
																local head, magnitude

																if not model:GetAttribute("Tamed") or model.Name == "Chick" then
																	head = model:FindFirstChild("Head")

																	if head then
																		if head:IsA("BasePart") then
																			if head:IsA("BasePart") then
																				magnitude = (head.Position - v27).Magnitude

																				if magnitude <= n8 then
																					n8 = magnitude
																					v28 = head
																					v29 = model
																				end
																			end
																		else
																			head = head:FindFirstChildWhichIsA("BasePart", true)

																			if head then
																				if head:IsA("BasePart") then
																					magnitude = (head.Position - v27).Magnitude

																					if magnitude <= n8 then
																						n8 = magnitude
																						v28 = head
																						v29 = model
																					end
																				end
																			else
																				head = model:FindFirstChild("HumanoidRootPart")

																				if head then
																					if head:IsA("BasePart") then
																						magnitude = (head.Position - v27).Magnitude

																						if magnitude <= n8 then
																							n8 = magnitude
																							v28 = head
																							v29 = model
																						end
																					end
																				else
																					head = model.PrimaryPart

																					if head then
																						if head:IsA("BasePart") then
																							magnitude = (head.Position - v27).Magnitude

																							if magnitude <= n8 then
																								n8 = magnitude
																								v28 = head
																								v29 = model
																							end
																						end
																					else
																						head = model:FindFirstChildWhichIsA("BasePart", true)

																						if head then
																							if head:IsA("BasePart") then
																								magnitude = (head.Position - v27).Magnitude

																								if magnitude <= n8 then
																									n8 = magnitude
																									v28 = head
																									v29 = model
																								end
																							end
																						end
																					end
																				end
																			end
																		end
																	else
																		head = model:FindFirstChild("HumanoidRootPart")

																		if head then
																			if head:IsA("BasePart") then
																				magnitude = (head.Position - v27).Magnitude

																				if magnitude <= n8 then
																					n8 = magnitude
																					v28 = head
																					v29 = model
																				end
																			end
																		else
																			head = model.PrimaryPart

																			if head then
																				if head:IsA("BasePart") then
																					magnitude = (head.Position - v27).Magnitude

																					if magnitude <= n8 then
																						n8 = magnitude
																						v28 = head
																						v29 = model
																					end
																				end
																			else
																				head = model:FindFirstChildWhichIsA("BasePart", true)

																				if head then
																					if head:IsA("BasePart") then
																						magnitude = (head.Position - v27).Magnitude

																						if magnitude <= n8 then
																							n8 = magnitude
																							v28 = head
																							v29 = model
																						end
																					end
																				end
																			end
																		end
																	end
																end
															end
														end
													end
												end
											end
										end
									end
								end
							end

							state = 2
						end
					end
				end

				local function fn17(arg)
					local v27 = arg
					if type(v27) ~= "table" or type(rawget(v27, "Ammo")) ~= "number" or type(rawget(v27, "MagazineSize")) ~= "number" or v27.MagazineSize <= v27.Ammo then
						return
					end
					local value = rawget(v27, "RealModel")

					if typeof(value) ~= "Instance" then
						return
					end
					local now = os.clock()
					local num = tonumber(rawget(v27, "__FN99NextReloadAttempt"))

					if num and now < num or not num and now < 0 then
						return
					end

					v27.__FN99NextReloadAttempt = now + 0.2
					if value:GetAttribute("ServerReloading") then
						return
					end
					local attribute = value:GetAttribute("AmmoType")

					if attribute then
						if attribute == "Energy" then
							return
						end
					end

					v27.Reloading = true

					local function fn18()
						return Client.Events.RequestReloadFirearm:InvokeServer(value)
					end

					local ok, result = pcall(fn18)
					v27.Reloading = false

					if ok then
						if type(result) == "table" then
							if result.Success == true then
								if type(result.Ammo) == "number" then
									v27.Ammo = result.Ammo
									v27.__FN99NextReloadAttempt = 0
									local num2 = tonumber(value:GetAttribute("ReloadFinishTime"))

									if num2 then
										if time() < num2 then
											value:SetAttribute("ReloadFinishTime", time())
										end
									end

									local v28 = getmetatable(v27)
									local value2 = rawget(v27, "UpdateAmmo") or type(v28) == "table" and rawget(v28, "UpdateAmmo")
									if type(value2) == "function" then
										pcall(value2, v27)
										return
									end
								end
							end
						end
					end
				end

				local function fn18(arg)
					local v27 = getmetatable(arg)
					local value = rawget(arg, "UpdateAmmo") or type(v27) == "table" and rawget(v27, "UpdateAmmo")
					if type(value) ~= "function" then
						return
					end
					pcall(value, arg)
				end

				local function fn19(arg, arg2, arg3)
					local v27 = arg
					local v28 = arg2
					local v29 = arg3

					if not (type(v27) ~= "table" or typeof(v28) ~= "Instance" or typeof(v29) ~= "Instance") and v28:IsDescendantOf(characters) then
						if v29:IsDescendantOf(v28) then
							local value = rawget(v27, "RealModel")
							if typeof(value) == "Instance" then
								if value:IsDescendantOf(localPlayer2) then
									local attribute = value:GetAttribute("AmmoType")
									local n12, n13, max, n14, n15, now, n16, v30, n17, fn20, ok, result, result2, n18, headshotMultiplier, n19, attribute2, turretRangedDamageMultiplier, num, v31, v32, v33, v34, n20, fn21, ok2, result3, v35, v36, n21, fn22

									if attribute then
										if attribute ~= "Energy" then
											if type(rawget(v27, "Ammo")) ~= "number" then
												fn17(v27)

												if type(rawget(v27, "Ammo")) ~= "number" or v27.Ammo <= 0 then
													return false
												end

												max = math.max
												n14 = tonumber(rawget(v27, "FireRate")) or 1
												n15 = max(n14, 0.08)
												now = time()
												n16 = tonumber(rawget(v27, "LastFired")) or 0
												if now < n16 + n15 then
													return false
												end
												v27.LastFired = time()
												v30 = Client.ProjectileClass.GetProjectileId()

												fn20 = function()
													return Client.Events.RegisterProjectile:InvokeServer(value, v30)
												end

												ok, result = pcall(fn20)
												result2 = result
												if not ok or type(result2) ~= "table" or result2.Success ~= true then
													return false
												end

												if attribute ~= "Energy" then
													v27.Ammo = math.max(0, v27.Ammo - 1)
													fn18(v27)
												else
													Client.EnergyResourceClient.ConsumeEnergy(v27.EnergyCost)
												end

												n18 = tonumber(rawget(v27, "ProjectileDamage")) or (tonumber(value:GetAttribute("ProjectileDamage")) or 0)

												if v29.Name == "Head" then
													if not rawget(v27, "ExplosionRadius") then
														headshotMultiplier = Client.GlobalSettings.HeadshotMultiplier or 1
														n18 *= headshotMultiplier
													end
												end

												if localPlayer2:GetAttribute("Class") == "Cyborg" then
													attribute2 = localPlayer2:GetAttribute("ClassLevel")

													if attribute2 then
														if attribute2 >= 2 then
															if attribute == "Energy" then
																n18 *= 1.25
															end
														end
													end
												end

												if v28:HasTag("Turret") then
													turretRangedDamageMultiplier = Client.GlobalSettings.TurretRangedDamageMultiplier or 1
													n18 *= turretRangedDamageMultiplier
												end

												num = tonumber(rawget(v27, "ExplosionRadius"))

												if num then
													v31 = Client
													v32 = v31.EnemyHandler.GetHitRegId()
													v33, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, v31.CombatUtility.GetExplosiveDamage(n18, 0, num), v32)

													fn21 = function()
														return Client.Events.ExplosiveProjectileDamageEnemy:InvokeServer({ { Model = v28, Distance = 0 } }, v30, v32, v29.Position)
													end

													ok2, result3 = pcall(fn21)

													if ok2 then
														ok2 = type(result3) == "table"

														if ok2 then
															ok2 = result3.Success == true

															if ok2 then
																if attribute ~= "Energy" and type(rawget(v27, "Ammo")) == "number" then
																	if v27.Ammo <= 0 then
																		task.spawn(fn17, v27)
																		return ok2
																	end
																end
															elseif type(v34) == "function" then
																pcall(v34)
															end
														elseif type(v34) == "function" then
															pcall(v34)
														end
													elseif type(v34) == "function" then
														pcall(v34)
													end
												else
													num = tonumber(value:GetAttribute("ExplosionRadius"))

													if num then
														v31 = Client
														v32 = v31.EnemyHandler.GetHitRegId()
														v33, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, v31.CombatUtility.GetExplosiveDamage(n18, 0, num), v32)

														fn21 = function()
															return Client.Events.ExplosiveProjectileDamageEnemy:InvokeServer({ { Model = v28, Distance = 0 } }, v30, v32, v29.Position)
														end

														ok2, result3 = pcall(fn21)

														if ok2 then
															ok2 = type(result3) == "table"

															if ok2 then
																ok2 = result3.Success == true

																if ok2 then
																	if attribute ~= "Energy" and type(rawget(v27, "Ammo")) == "number" then
																		if v27.Ammo <= 0 then
																			task.spawn(fn17, v27)
																			return ok2
																		end
																	end
																elseif type(v34) == "function" then
																	pcall(v34)
																end
															elseif type(v34) == "function" then
																pcall(v34)
															end
														elseif type(v34) == "function" then
															pcall(v34)
														end
													else
														v35, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, n18)
														v36 = v35
														if not v36 then
															return false
														end

														fn22 = function()
															return Client.Events.ProjectileDamageEnemy:InvokeServer(v28, v30, v36, v29)
														end

														ok2, result3 = pcall(fn22)

														if ok2 then
															ok2 = type(result3) == "table"

															if ok2 then
																ok2 = result3.Success == true

																if ok2 then
																	if attribute ~= "Energy" then
																		if type(rawget(v27, "Ammo")) == "number" then
																			if v27.Ammo <= 0 then
																				task.spawn(fn17, v27)
																				return ok2
																			end
																		end

																		return ok2
																	end

																	return ok2
																end
															end
															if type(v34) == "function" then
																pcall(v34)
															end

															return ok2
														elseif type(v34) == "function" then
															pcall(v34)
														end

														return ok2
													end
												end
											elseif v27.Ammo <= 0 then
												fn17(v27)

												if type(rawget(v27, "Ammo")) ~= "number" or v27.Ammo <= 0 then
													return false
												end

												max = math.max
												n14 = tonumber(rawget(v27, "FireRate")) or 1
												n15 = max(n14, 0.08)
												now = time()
												n16 = tonumber(rawget(v27, "LastFired")) or 0
												if now < n16 + n15 then
													return false
												end
												v27.LastFired = time()
												v30 = Client.ProjectileClass.GetProjectileId()

												fn20 = function()
													return Client.Events.RegisterProjectile:InvokeServer(value, v30)
												end

												ok, result = pcall(fn20)
												result2 = result
												if not ok or type(result2) ~= "table" or result2.Success ~= true then
													return false
												end

												if attribute ~= "Energy" then
													v27.Ammo = math.max(0, v27.Ammo - 1)
													fn18(v27)
												else
													Client.EnergyResourceClient.ConsumeEnergy(v27.EnergyCost)
												end

												n18 = tonumber(rawget(v27, "ProjectileDamage")) or (tonumber(value:GetAttribute("ProjectileDamage")) or 0)

												if v29.Name == "Head" then
													if not rawget(v27, "ExplosionRadius") then
														headshotMultiplier = Client.GlobalSettings.HeadshotMultiplier or 1
														n18 *= headshotMultiplier
													end
												end

												if localPlayer2:GetAttribute("Class") == "Cyborg" then
													attribute2 = localPlayer2:GetAttribute("ClassLevel")

													if attribute2 then
														if attribute2 >= 2 then
															if attribute == "Energy" then
																n18 *= 1.25
															end
														end
													end
												end

												if v28:HasTag("Turret") then
													turretRangedDamageMultiplier = Client.GlobalSettings.TurretRangedDamageMultiplier or 1
													n18 *= turretRangedDamageMultiplier
												end

												num = tonumber(rawget(v27, "ExplosionRadius"))

												if not num then
													num = tonumber(value:GetAttribute("ExplosionRadius"))

													if not num then
														v35, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, n18)
														v36 = v35
														if not v36 then
															return false
														end

														fn22 = function()
															return Client.Events.ProjectileDamageEnemy:InvokeServer(v28, v30, v36, v29)
														end

														ok2, result3 = pcall(fn22)

														if ok2 then
															ok2 = type(result3) == "table"

															if not ok2 then
																if type(v34) == "function" then
																	pcall(v34)
																end

																return ok2
															end

															ok2 = result3.Success == true

															if not ok2 then
																if type(v34) == "function" then
																	pcall(v34)
																end

																return ok2
															end

															if attribute ~= "Energy" and type(rawget(v27, "Ammo")) == "number" then
																if v27.Ammo <= 0 then
																	task.spawn(fn17, v27)
																	return ok2
																end
															end
														elseif type(v34) == "function" then
															pcall(v34)
														end

														return ok2
													end
												end
												v31 = Client
												v32 = v31.EnemyHandler.GetHitRegId()
												v33, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, v31.CombatUtility.GetExplosiveDamage(n18, 0, num), v32)

												fn21 = function()
													return Client.Events.ExplosiveProjectileDamageEnemy:InvokeServer({ { Model = v28, Distance = 0 } }, v30, v32, v29.Position)
												end

												ok2, result3 = pcall(fn21)

												if ok2 then
													ok2 = type(result3) == "table"

													if ok2 then
														ok2 = result3.Success == true

														if ok2 then
															if attribute ~= "Energy" and type(rawget(v27, "Ammo")) == "number" then
																if v27.Ammo <= 0 then
																	task.spawn(fn17, v27)
																	return ok2
																end
															end
														elseif type(v34) == "function" then
															pcall(v34)
														end
													elseif type(v34) == "function" then
														pcall(v34)
													end
												elseif type(v34) == "function" then
													pcall(v34)
												end
											else
												max = math.max
												n14 = tonumber(rawget(v27, "FireRate")) or 1
												n15 = max(n14, 0.08)
												now = time()
												n16 = tonumber(rawget(v27, "LastFired")) or 0
												if now < n16 + n15 then
													return false
												end
												v27.LastFired = time()
												v30 = Client.ProjectileClass.GetProjectileId()

												fn20 = function()
													return Client.Events.RegisterProjectile:InvokeServer(value, v30)
												end

												ok, result = pcall(fn20)
												result2 = result
												if not ok or type(result2) ~= "table" or result2.Success ~= true then
													return false
												end

												if attribute ~= "Energy" then
													v27.Ammo = math.max(0, v27.Ammo - 1)
													fn18(v27)
												else
													Client.EnergyResourceClient.ConsumeEnergy(v27.EnergyCost)
												end

												n18 = tonumber(rawget(v27, "ProjectileDamage")) or (tonumber(value:GetAttribute("ProjectileDamage")) or 0)

												if v29.Name == "Head" then
													if not rawget(v27, "ExplosionRadius") then
														headshotMultiplier = Client.GlobalSettings.HeadshotMultiplier or 1
														n18 *= headshotMultiplier
													end
												end

												if localPlayer2:GetAttribute("Class") == "Cyborg" then
													attribute2 = localPlayer2:GetAttribute("ClassLevel")

													if attribute2 then
														if attribute2 >= 2 then
															if attribute == "Energy" then
																n18 *= 1.25
															end
														end
													end
												end

												if v28:HasTag("Turret") then
													turretRangedDamageMultiplier = Client.GlobalSettings.TurretRangedDamageMultiplier or 1
													n18 *= turretRangedDamageMultiplier
												end

												num = tonumber(rawget(v27, "ExplosionRadius"))

												if not num then
													num = tonumber(value:GetAttribute("ExplosionRadius"))

													if not num then
														v35, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, n18)
														v36 = v35
														if not v36 then
															return false
														end

														fn22 = function()
															return Client.Events.ProjectileDamageEnemy:InvokeServer(v28, v30, v36, v29)
														end

														ok2, result3 = pcall(fn22)

														if ok2 then
															ok2 = type(result3) == "table"

															if not ok2 then
																if type(v34) == "function" then
																	pcall(v34)
																end

																return ok2
															end

															ok2 = result3.Success == true

															if not ok2 then
																if type(v34) == "function" then
																	pcall(v34)
																end

																return ok2
															end

															if attribute ~= "Energy" and type(rawget(v27, "Ammo")) == "number" then
																if v27.Ammo <= 0 then
																	task.spawn(fn17, v27)
																	return ok2
																end
															end
														elseif type(v34) == "function" then
															pcall(v34)
														end

														return ok2
													end
												end
												v31 = Client
												v32 = v31.EnemyHandler.GetHitRegId()
												v33, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, v31.CombatUtility.GetExplosiveDamage(n18, 0, num), v32)

												fn21 = function()
													return Client.Events.ExplosiveProjectileDamageEnemy:InvokeServer({ { Model = v28, Distance = 0 } }, v30, v32, v29.Position)
												end

												ok2, result3 = pcall(fn21)

												if ok2 then
													ok2 = type(result3) == "table"

													if ok2 then
														ok2 = result3.Success == true

														if ok2 then
															if attribute ~= "Energy" and type(rawget(v27, "Ammo")) == "number" then
																if v27.Ammo <= 0 then
																	task.spawn(fn17, v27)
																	return ok2
																end
															end
														elseif type(v34) == "function" then
															pcall(v34)
														end
													elseif type(v34) == "function" then
														pcall(v34)
													end
												elseif type(v34) == "function" then
													pcall(v34)
												end
											end
										else
											if not Client.EnergyResourceClient.CanUseEnergy(v27.EnergyCost) then
												return false
											end
											max = math.max
											n14 = tonumber(rawget(v27, "FireRate")) or 1
											n15 = max(n14, 0.08)
											now = time()
											n16 = tonumber(rawget(v27, "LastFired")) or 0
											if now < n16 + n15 then
												return false
											end
											v27.LastFired = time()
											v30 = Client.ProjectileClass.GetProjectileId()

											fn20 = function()
												return Client.Events.RegisterProjectile:InvokeServer(value, v30)
											end

											ok, result = pcall(fn20)
											result2 = result
											if not ok or type(result2) ~= "table" or result2.Success ~= true then
												return false
											end

											if attribute ~= "Energy" then
												v27.Ammo = math.max(0, v27.Ammo - 1)
												fn18(v27)
											else
												Client.EnergyResourceClient.ConsumeEnergy(v27.EnergyCost)
											end

											n18 = tonumber(rawget(v27, "ProjectileDamage")) or (tonumber(value:GetAttribute("ProjectileDamage")) or 0)

											if v29.Name == "Head" then
												if not rawget(v27, "ExplosionRadius") then
													headshotMultiplier = Client.GlobalSettings.HeadshotMultiplier or 1
													n18 *= headshotMultiplier
												end
											end

											if localPlayer2:GetAttribute("Class") == "Cyborg" then
												attribute2 = localPlayer2:GetAttribute("ClassLevel")

												if attribute2 then
													if attribute2 >= 2 then
														if attribute == "Energy" then
															n18 *= 1.25
														end
													end
												end
											end

											if v28:HasTag("Turret") then
												turretRangedDamageMultiplier = Client.GlobalSettings.TurretRangedDamageMultiplier or 1
												n18 *= turretRangedDamageMultiplier
											end

											num = tonumber(rawget(v27, "ExplosionRadius"))

											if num then
												v31 = Client
												v32 = v31.EnemyHandler.GetHitRegId()
												v33, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, v31.CombatUtility.GetExplosiveDamage(n18, 0, num), v32)

												fn21 = function()
													return Client.Events.ExplosiveProjectileDamageEnemy:InvokeServer({ { Model = v28, Distance = 0 } }, v30, v32, v29.Position)
												end

												ok2, result3 = pcall(fn21)
											else
												num = tonumber(value:GetAttribute("ExplosionRadius"))

												if num then
													v31 = Client
													v32 = v31.EnemyHandler.GetHitRegId()
													v33, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, v31.CombatUtility.GetExplosiveDamage(n18, 0, num), v32)

													fn21 = function()
														return Client.Events.ExplosiveProjectileDamageEnemy:InvokeServer({ { Model = v28, Distance = 0 } }, v30, v32, v29.Position)
													end

													ok2, result3 = pcall(fn21)
												else
													v35, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, n18)
													v36 = v35
													if not v36 then
														return false
													end

													fn22 = function()
														return Client.Events.ProjectileDamageEnemy:InvokeServer(v28, v30, v36, v29)
													end

													ok2, result3 = pcall(fn22)
												end
											end
											if ok2 then
												ok2 = type(result3) == "table"

												if ok2 then
													ok2 = result3.Success == true

													if ok2 then
														if attribute ~= "Energy" and type(rawget(v27, "Ammo")) == "number" then
															if v27.Ammo <= 0 then
																task.spawn(fn17, v27)
																return ok2
															end
														end
													elseif type(v34) == "function" then
														pcall(v34)
													end
												elseif type(v34) == "function" then
													pcall(v34)
												end
											elseif type(v34) == "function" then
												pcall(v34)
											end
										end
									else
										attribute = "RifleAmmo"

										if type(rawget(v27, "Ammo")) ~= "number" or v27.Ammo <= 0 then
											fn17(v27)

											if type(rawget(v27, "Ammo")) ~= "number" or v27.Ammo <= 0 then
												return false
											end

											max = math.max
											n14 = tonumber(rawget(v27, "FireRate")) or 1
											n15 = max(n14, 0.08)
											now = time()
											n16 = tonumber(rawget(v27, "LastFired")) or 0
											if now < n16 + n15 then
												return false
											end
											v27.LastFired = time()
											v30 = Client.ProjectileClass.GetProjectileId()

											fn20 = function()
												return Client.Events.RegisterProjectile:InvokeServer(value, v30)
											end

											ok, result = pcall(fn20)
											result2 = result
											if not ok or type(result2) ~= "table" or result2.Success ~= true then
												return false
											end

											if attribute ~= "Energy" then
												v27.Ammo = math.max(0, v27.Ammo - 1)
												fn18(v27)
											else
												Client.EnergyResourceClient.ConsumeEnergy(v27.EnergyCost)
											end

											n18 = tonumber(rawget(v27, "ProjectileDamage")) or (tonumber(value:GetAttribute("ProjectileDamage")) or 0)

											if v29.Name == "Head" then
												if not rawget(v27, "ExplosionRadius") then
													headshotMultiplier = Client.GlobalSettings.HeadshotMultiplier or 1
													n18 *= headshotMultiplier
												end
											end

											if localPlayer2:GetAttribute("Class") == "Cyborg" then
												attribute2 = localPlayer2:GetAttribute("ClassLevel")

												if attribute2 then
													if attribute2 >= 2 then
														if attribute == "Energy" then
															n18 *= 1.25
														end
													end
												end
											end

											if v28:HasTag("Turret") then
												turretRangedDamageMultiplier = Client.GlobalSettings.TurretRangedDamageMultiplier or 1
												n18 *= turretRangedDamageMultiplier
											end

											num = tonumber(rawget(v27, "ExplosionRadius"))

											if not num then
												num = tonumber(value:GetAttribute("ExplosionRadius"))

												if not num then
													v35, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, n18)
													v36 = v35
													if not v36 then
														return false
													end

													fn22 = function()
														return Client.Events.ProjectileDamageEnemy:InvokeServer(v28, v30, v36, v29)
													end

													ok2, result3 = pcall(fn22)

													if ok2 then
														ok2 = type(result3) == "table"

														if not ok2 then
															if type(v34) == "function" then
																pcall(v34)
															end

															return ok2
														end

														ok2 = result3.Success == true

														if not ok2 then
															if type(v34) == "function" then
																pcall(v34)
															end

															return ok2
														end

														if attribute ~= "Energy" and type(rawget(v27, "Ammo")) == "number" then
															if v27.Ammo <= 0 then
																task.spawn(fn17, v27)
																return ok2
															end
														end
													elseif type(v34) == "function" then
														pcall(v34)
													end

													return ok2
												end
											end
										else
											n15 = math.max(tonumber(rawget(v27, "FireRate")) or 1, 0.08)
											if time() < (tonumber(rawget(v27, "LastFired")) or 0) + n15 then
												return false
											end
											v27.LastFired = time()
											v30 = Client.ProjectileClass.GetProjectileId()

											fn20 = function()
												return Client.Events.RegisterProjectile:InvokeServer(value, v30)
											end

											ok, result2 = pcall(fn20)
											if not ok or type(result2) ~= "table" or result2.Success ~= true then
												return false
											end

											if attribute ~= "Energy" then
												v27.Ammo = math.max(0, v27.Ammo - 1)
												fn18(v27)
											else
												Client.EnergyResourceClient.ConsumeEnergy(v27.EnergyCost)
											end

											n18 = tonumber(rawget(v27, "ProjectileDamage")) or (tonumber(value:GetAttribute("ProjectileDamage")) or 0)

											if v29.Name == "Head" then
												if not rawget(v27, "ExplosionRadius") then
													n18 *= Client.GlobalSettings.HeadshotMultiplier or 1
												end
											end

											if localPlayer2:GetAttribute("Class") == "Cyborg" then
												attribute2 = localPlayer2:GetAttribute("ClassLevel")

												if attribute2 then
													if attribute2 >= 2 then
														if attribute == "Energy" then
															n18 *= 1.25
														end
													end
												end
											end

											if v28:HasTag("Turret") then
												n18 *= Client.GlobalSettings.TurretRangedDamageMultiplier or 1
											end

											num = tonumber(rawget(v27, "ExplosionRadius"))

											if not num then
												num = tonumber(value:GetAttribute("ExplosionRadius"))

												if not num then
													v36, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, n18)
													if not v36 then
														return false
													end

													fn22 = function()
														return Client.Events.ProjectileDamageEnemy:InvokeServer(v28, v30, v36, v29)
													end

													ok2, result3 = pcall(fn22)

													if ok2 then
														ok2 = type(result3) == "table"

														if not ok2 then
															if type(v34) == "function" then
																pcall(v34)
															end

															return ok2
														end

														ok2 = result3.Success == true

														if not ok2 then
															if type(v34) == "function" then
																pcall(v34)
															end

															return ok2
														end

														if attribute ~= "Energy" and type(rawget(v27, "Ammo")) == "number" then
															if v27.Ammo <= 0 then
																task.spawn(fn17, v27)
																return ok2
															end
														end
													elseif type(v34) == "function" then
														pcall(v34)
													end

													return ok2
												end
											end
										end
										v31 = Client
										v32 = v31.EnemyHandler.GetHitRegId()
										v33, v34 = Client.EnemyHandler.ApplyLocalDamage(v28, v31.CombatUtility.GetExplosiveDamage(n18, 0, num), v32)

										fn21 = function()
											return Client.Events.ExplosiveProjectileDamageEnemy:InvokeServer({ { Model = v28, Distance = 0 } }, v30, v32, v29.Position)
										end

										ok2, result3 = pcall(fn21)

										if ok2 then
											ok2 = type(result3) == "table"

											if ok2 then
												ok2 = result3.Success == true

												if ok2 then
													if attribute ~= "Energy" and type(rawget(v27, "Ammo")) == "number" then
														if v27.Ammo <= 0 then
															task.spawn(fn17, v27)
															return ok2
														end
													end
												elseif type(v34) == "function" then
													pcall(v34)
												end
											elseif type(v34) == "function" then
												pcall(v34)
											end
										elseif type(v34) == "function" then
											pcall(v34)
										end
									end

									return ok2
								end

								return false
							end
						end

						return false
					end

					return false
				end

				v25:Toggle({
					Title = "Gun Aura",
					Default = false,
					Callback = function(gunAura)
						_G.GunAura = gunAura
						local v27 = _G
						v27.__FN99GunAuraLoopVersion = (tonumber(_G.__FN99GunAuraLoopVersion) or 0) + 1
						local fN99GunAuraLoopVersion = _G.__FN99GunAuraLoopVersion

						if gunAura then
							task.spawn(function()
								while _G.GunAura do
									if _G.__FN99GunAuraLoopVersion == fN99GunAuraLoopVersion then
										local n8 = 0.1

										pcall(function()
											local character = localPlayer2.Character

											if character then
												character = character:FindFirstChild("HumanoidRootPart")

												if character then
													local v28 = fn15()

													if v28 then
														if type(rawget(v28, "Ammo")) == "number" then
															if v28.Ammo <= 0 then
																fn17(v28)
															end
														end

														local value = rawget(v28, "Model")
														local position

														if typeof(value) == "Instance" then
															local barrel = value:FindFirstChild("Barrel", true)

															if barrel and barrel:IsA("BasePart") then
																position = barrel.Position or character.Position
															else
																position = character.Position
															end
														else
															position = character.Position
														end

														local v29, v30 = fn16(position)

														if v29 then
															if v30 then
																local v31 = getthreadidentity or getidentity
																local v32 = setthreadidentity or setidentity
																local v33

																if type(v31) ~= "function" then
																	v33 = nil
																else
																	v33 = v31() or nil
																end

																if type(v32) == "function" then
																	pcall(v32, 2)
																end

																pcall(fn19, v28, v29, v30)

																if type(v32) == "function" then
																	if v33 ~= nil then
																		pcall(v32, v33)
																	end
																end
															end
														end

														local max = math.max
														n8 = math.clamp(max(tonumber(rawget(v28, "FireRate")) or 0.1, 0.05) * 0.5, 0.05, 0.15)
														return
													end
												end

												return
											end
										end)

										task.wait(n8)
										continue
									end

									break
								end
							end)

							return
						end
					end,
				})
			end

			v25:Slider({
				Title = "Gun Aura Range",
				Step = 1,
				Value = { Min = 10, Max = 500, Default = 150 },
				Callback = function(arg)
					_G.GunAuraRange = tonumber(arg) or 150
				end,
			})

			RunService.Heartbeat:Wait()

			do
				local v26 = v4:Section({ Title = "Tree Aura", Icon = "axe", Box = true, BoxBorder = true, Opened = true })

				v26:Slider({
					Title = "Chop Aura Range",
					Step = 1,
					Value = { Min = 50, Max = 150, Default = 100 },
					Callback = function(arg)
						_G.ChopAuraRange = tonumber(arg)
					end,
				})

				local tbl3 = {}

				local function fn14(arg)
					if arg then
						local isModel = arg:IsA("Model")

						if isModel then
							isModel = arg:GetAttribute("Resource") == "Tree"

							if isModel then
								isModel = arg:GetAttribute("AllowTool_GenericAxe") == true

								if not isModel then
									isModel = arg:GetAttribute("AllowTool_Chainsaw") == true

									if not isModel then
										isModel = arg:FindFirstChild("Trunk")
										if isModel then
											return (arg:FindFirstChild("HitRegisters"))
										end
									end
								end
							end
						end

						return isModel
					end

					return arg
				end

				local function fn15()
					local tbl4 = {}

					for k in pairs(tbl3) do
						table.insert(tbl4, k)
					end

					table.sort(tbl4, function(arg, arg2)
						return string.lower(arg) < string.lower(arg2)
					end)

					return tbl4
				end

				local function fn16(arg2)
					if arg2 then
						if fn14(arg2) then
							tbl3[arg2.Name] = true
						end

						local now = os.clock()
						local v27 = ipairs
						local v28 = table.pack(arg2:GetDescendants())

						for _, v29 in v27(table.unpack(v28, 1, v28.n)) do
							if fn14(v29) then
								tbl3[v29.Name] = true
							end

							if os.clock() - now >= 0.002 then
								task.wait()
								now = os.clock()
							end
						end

						return
					end
				end

				local map = workspace:FindFirstChild("Map")

				if map then
					fn16(map:FindFirstChild("Foliage"))
					fn16(map:FindFirstChild("Landmarks"))
				end

				local v27 = v26:Dropdown({
					Title = "Tree Type",
					Flag = "Main_TreeAura_Dropdown_Tree_Type_v2",
					Values = fn15(),
					Value = { "Select All" },
					Multi = true,
					Callback = function(chopTreeType)
						_G.ChopTreeType = chopTreeType
					end,
				})

				local flag5 = false

				local function fn17(arg)
					if fn14(arg) then
						if not tbl3[arg.Name] then
							tbl3[arg.Name] = true
							if not flag5 then
								flag5 = true

								task.delay(0.4, function()
									flag5 = false
									if v27 then
										v27:Refresh(fn15())
										return
									end
								end)
							end
						end

						return
					end
				end

				if getgenv().__FN99TreeCatalogConnections then
					local v28, v29, v30 = ipairs(getgenv().__FN99TreeCatalogConnections)

					i_1 = geniter({}, v28, v29, v30)

					for _, v31 in v28, v29, v30 do
						pcall(function()
							v31:Disconnect()
						end)
					end
				end

				getgenv().__FN99TreeCatalogConnections = {}

				local function fn18(arg, arg2)
					if arg2 then
						local insert = table.insert
						local fN99TreeCatalogConnections = getgenv().__FN99TreeCatalogConnections
						local descendantAdded = arg2.DescendantAdded
						local connect = descendantAdded.Connect
						local n8 = 220571506

						local function fn19(arg3)
							local isModel = arg3:IsA("Model")
							local model

							if n8 ~= 436027684 then
								n8 = bit32.bxor(n8, 2242485919)

								if isModel then
									model = arg3
								else
									model = arg3:FindFirstAncestorOfClass("Model")
								end
							elseif isModel then
								model = arg3

								task.defer(function()
									fn17(model)
								end)

								return
							else
								model = arg3:FindFirstAncestorOfClass("Model")

								task.defer(function()
									fn17(model)
								end)

								return
							end

							task.defer(function()
								fn17(model)
							end)
						end

						local v28 = bit32.bxor(arg, 374257084)
						n8 = bit32.bxor(220571506, v28)
						insert(fN99TreeCatalogConnections, connect(descendantAdded, fn19))
						return
					end
				end

				if map then
					fn18(43406314, map:FindFirstChild("Foliage"))
					fn18(43406314, map:FindFirstChild("Landmarks"))
				end

				local overlapParams = OverlapParams.new()
				overlapParams.FilterType = Enum.RaycastFilterType.Include
				overlapParams.MaxParts = 0
				local genv2 = getgenv()

				local function fn19(arg, arg2)
					if arg then
						while arg ~= arg2 do
							if fn14(arg) then
								return arg
							end
							arg = arg.Parent
							if arg then
								continue
							end
							break
						end
					end

					return nil
				end

				v26:Toggle({
					Title = "Tree Aura",
					Default = false,
					Callback = function(chopAura)
						_G.ChopAura = chopAura
						genv2.__FN99ChopAuraRunId = (genv2.__FN99ChopAuraRunId or 0) + 1
						local fN99ChopAuraRunId = genv2.__FN99ChopAuraRunId

						if chopAura then
							task.spawn(function()
								while _G.ChopAura do
									if genv2.__FN99ChopAuraRunId == fN99ChopAuraRunId then
										local character = localPlayer2.Character
										local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
										local inventory2 = localPlayer2:FindFirstChild("Inventory")
										local map2 = v23:FindFirstChild("Map")
										local foliage, landmarks

										if map2 then
											foliage = map2:FindFirstChild("Foliage")
											landmarks = map2:FindFirstChild("Landmarks")
										else
											foliage = map2
											landmarks = map2
										end

										if humanoidRootPart then
											if inventory2 then
												if foliage then
													if not landmarks then
														task.wait(0.35)
													else
														local v28, v29, v30 = ipairs(character:GetChildren())
														local i_1 = geniter({}, v28, v29, v30)
														local v31 = nil
														local exitTo = nil

														for _, v32 in v28, v29, v30 do
															if v32:IsA("Model") and v32:GetAttribute("WeaponResourceDamage") then
																exitTo = 1
																break
															else
																v31 = nil
															end
														end

														local s_1, attribute, v32, v33, v34, v35, tbl4, v36, chopTreeType, v37, v38, v39, tbl5, tbl6, now, n8, v40, v41, v42, v43, n9, flag6

														if exitTo == 1 then
															v31 = t3_1

															attribute = v31:GetAttribute("WeaponResourceDamage")
															v32 = nil
															v33, v34, v35 = ipairs(inventory2:GetChildren())
															i_1 = geniter({}, v33, v34, v35)

															for _, v44 in v33, v34, v35 do
																if v44:IsA("Model") then
																	if v44:GetAttribute("WeaponResourceDamage") == attribute then
																		if v44:GetAttribute("Owner") then
																			v32 = v44
																			break
																		end
																	end
																end
															end

															if not v32 then
																task.wait(0.3)
															else
																tbl4 = {}
																v36 = ipairs
																chopTreeType = _G.ChopTreeType or {}
																v37, v38, v39 = v36(chopTreeType)
																i_1 = geniter({}, v37, v38, v39)

																for _, v44 in v37, v38, v39 do
																	tbl4[v44] = true
																end

																overlapParams.FilterDescendantsInstances = { foliage, landmarks }
																tbl5 = {}
																tbl6 = {}
																now = os.clock()
																n8 = tonumber(_G.ChopAuraRange) or 100
																v40, v41, v42 = ipairs(v23:GetPartBoundsInRadius(humanoidRootPart.Position, n8, overlapParams))
																i_1 = geniter({}, v40, v41, v42)

																for _, v44 in v40, v41, v42 do
																	if _G.ChopAura then
																		if genv2.__FN99ChopAuraRunId == fN99ChopAuraRunId then
																			v43 = fn19(v44, map2)

																			if v43 then
																				if not tbl5[v43] then
																					if tbl4[v43.Name] then
																						tbl5[v43] = true
																						n9 = #tbl6 + 1
																						tbl6[n9] = v43
																					end
																				end
																			end

																			if os.clock() - now >= 0.002 then
																				task.wait()
																				now = os.clock()
																			end

																			continue
																		end
																	end

																	break
																end

																task.wait(0.05)
															end
														else
															if v31 then
																attribute = v31:GetAttribute("WeaponResourceDamage")
																v32 = nil
																v33, v34, v35 = ipairs(inventory2:GetChildren())
																i_1 = geniter({}, v33, v34, v35)

																for _, v44 in v33, v34, v35 do
																	if v44:IsA("Model") then
																		if v44:GetAttribute("WeaponResourceDamage") == attribute then
																			if v44:GetAttribute("Owner") then
																				v32 = v44
																				break
																			end
																		end
																	end
																end

																if not v32 then
																	task.wait(0.3)
																else
																	tbl4 = {}
																	v36 = ipairs
																	chopTreeType = _G.ChopTreeType or {}
																	v37, v38, v39 = v36(chopTreeType)
																	i_1 = geniter({}, v37, v38, v39)

																	for _, v44 in v37, v38, v39 do
																		tbl4[v44] = true
																	end

																	overlapParams.FilterDescendantsInstances = { foliage, landmarks }
																	tbl5 = {}
																	tbl6 = {}
																	now = os.clock()
																	n8 = tonumber(_G.ChopAuraRange) or 100
																	v40, v41, v42 = ipairs(v23:GetPartBoundsInRadius(humanoidRootPart.Position, n8, overlapParams))
																	i_1 = geniter({}, v40, v41, v42)

																	for _, v44 in v40, v41, v42 do
																		if _G.ChopAura then
																			if genv2.__FN99ChopAuraRunId == fN99ChopAuraRunId then
																				v43 = fn19(v44, map2)

																				if v43 then
																					if not tbl5[v43] then
																						if tbl4[v43.Name] then
																							tbl5[v43] = true
																							n9 = #tbl6 + 1
																							tbl6[n9] = v43
																						end
																					end
																				end

																				if os.clock() - now >= 0.002 then
																					task.wait()
																					now = os.clock()
																				end

																				continue
																			end
																		end

																		break
																	end

																	task.wait(0.05)
																end
															else
																task.wait(0.3)
															end
														end
													end

													continue
												end
											end
										end

										task.wait(0.35)
										continue
									end

									break
								end
							end)

							return
						end
					end,
				})
			end

			v4:Space()

			local v26 = v4:Section({
				Title = "Creature Control",
				ConfigFlagKey = "Stun",
				Icon = "zap",
				Box = true,
				BoxBorder = true,
				Opened = true,
			})

			v26:Toggle({
				Title = "Auto Stun Deer",
				Default = false,
				Callback = function(autoStunDeer)
					_G.AutoStunDeer = autoStunDeer

					if autoStunDeer then
						task.spawn(function()
							local monsterHitByTorch = game:GetService("ReplicatedStorage").RemoteEvents:WaitForChild("MonsterHitByTorch")
							local characters2 = workspace:WaitForChild("Characters")

							while _G.AutoStunDeer do
								task.wait(0.1)
								local deer = characters2:FindFirstChild("Deer")

								if deer then
									local tbl3 = { deer }

									pcall(function()
										monsterHitByTorch:InvokeServer(unpack(tbl3))
									end)
								end
							end
						end)

						return
					end
				end,
			})

			v26:Toggle({
				Title = "Auto Stun Owl",
				Default = false,
				Callback = function(autoStunOwl)
					_G.AutoStunOwl = autoStunOwl

					if autoStunOwl then
						task.spawn(function()
							local monsterHitByTorch = game:GetService("ReplicatedStorage").RemoteEvents:WaitForChild("MonsterHitByTorch")
							local characters2 = workspace:WaitForChild("Characters")

							while _G.AutoStunOwl do
								task.wait(0.1)
								local owl = characters2:FindFirstChild("Owl")

								if owl then
									local tbl3 = { owl }

									pcall(function()
										monsterHitByTorch:InvokeServer(unpack(tbl3))
									end)
								end
							end
						end)

						return
					end
				end,
			})

			v26:Toggle({
				Title = "Auto Stun Ram",
				Default = false,
				Callback = function(autoStunRam)
					_G.AutoStunRam = autoStunRam

					if autoStunRam then
						task.spawn(function()
							local monsterHitByTorch = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("MonsterHitByTorch")
							local characters2 = workspace:WaitForChild("Characters")

							while _G.AutoStunRam do
								task.wait(0.1)
								local v27 = nil

								for _, child in ipairs(characters2:GetChildren()) do
									if child.Name ~= "Ram" then
										v27 = nil
									else
										v27 = child
										break
									end
								end

								if v27 then
									local tbl3 = { v27 }

									pcall(function()
										monsterHitByTorch:InvokeServer(unpack(tbl3))
									end)
								end
							end
						end)

						return
					end
				end,
			})

			v26:Toggle({
				Title = "Auto Stun Cat",
				Default = false,
				Callback = function(autoStunCat)
					_G.AutoStunCat = autoStunCat

					if autoStunCat then
						task.spawn(function()
							local monsterHitByTorch = game:GetService("ReplicatedStorage").RemoteEvents:WaitForChild("MonsterHitByTorch")
							local characters2 = workspace:WaitForChild("Characters")

							while _G.AutoStunCat do
								task.wait(0.1)
								local cat = characters2:FindFirstChild("Cat")

								if cat then
									local tbl3 = { cat }

									pcall(function()
										monsterHitByTorch:InvokeServer(unpack(tbl3))
									end)
								end
							end
						end)

						return
					end
				end,
			})

			do
				local flag5 = false
				local flag6 = flag5

				local tbl3 = {
					NPCProjectileDamagePlayer = true,
					ClientTriggerNPCAttack = true,
					CheckLightningDamage = true,
					JungleSpikeTrapDamage = true,
					TriggerArrowTrap = true,
					HitByBatScream = true,
					DamagePlayer = true,
				}

				local function fn14(arg)
					if tbl3[arg] then
						return true
					end
					local v27 = string.lower(arg)
					if v27:find("lightningdamage", 1, true) or v27:find("spiketrapdamage", 1, true) or v27:find("arrowtrap", 1, true) or v27:find("batscream", 1, true) or v27:find("projectileplayer", 1, true) or v27:find("damageplayer", 1, true) or v27:find("npcdamage", 1, true) or v27:find("triggerattack", 1, true) then
						return true
					end
					return false
				end

				local function fn15()
					if flag6 then
						return
					end
					flag6 = true

					if typeof(hookfunction) == "function" then
						local v27 = pcall

						v27(function()
							local v28

							v28 = hookfunction(Instance.new("RemoteEvent").FireServer, function(arg, ...)
								if flag5 then
									if arg then
										if fn14(tostring(arg.Name)) then
											return
										end
									end
								end

								return v28(arg, ...)
							end)
						end)

						v27(function()
							local v28

							v28 = hookfunction(Instance.new("RemoteFunction").InvokeServer, function(arg, ...)
								if flag5 then
									if arg then
										if fn14(tostring(arg.Name)) then
											return
										end
									end
								end

								return v28(arg, ...)
							end)
						end)
					end

					if typeof(hookmetamethod) == "function" then
						if typeof(getnamecallmethod) == "function" then
							local v27 = nil

							v27 = hookmetamethod(game, "__namecall", function(arg, ...)
								local v28 = getnamecallmethod()
								local str

								if v28 ~= "FireServer" then
									if v28 == "InvokeServer" then
										if flag5 then
											str = tostring(arg.Name)
											if fn14(str) then
												return
											end
										end
									end
								elseif flag5 then
									str = tostring(arg.Name)
									if fn14(str) then
										return
									end
								end

								return v27(arg, ...)
							end)

							return
						end
					end

					if typeof(hookfunction) == "function" then
						if typeof(getrawmetatable) == "function" then
							if typeof(getnamecallmethod) == "function" then
								local v27 = getrawmetatable(game)

								if v27 then
									if v27.__namecall then
										local v28 = nil

										v28 = hookfunction(v27.__namecall, function(arg, ...)
											local v29 = getnamecallmethod()
											local str

											if v29 ~= "FireServer" then
												if v29 == "InvokeServer" then
													if flag5 then
														str = tostring(arg.Name)
														if fn14(str) then
															return
														end
													end
												end
											elseif flag5 then
												str = tostring(arg.Name)
												if fn14(str) then
													return
												end
											end

											return v28(arg, ...)
										end)

										return
									end
								end
							end
						end
					end
				end

				RunService.Heartbeat:Wait()
				v4:Space()

				local v27 = v4:Section({
					Title = "Survival",
					ConfigFlagKey = "Godmode",
					Icon = "shield",
					Box = true,
					BoxBorder = true,
					Opened = true,
				})

				v27:Button({
					Title = "Godmode",
					Callback = function()
						v:Dialog({
							Title = "Survival",
							Content = "Godmode was patched, please use anti hit (you can still get damaged by hunger)",
							Icon = "shield-alert",
							Buttons = {
								{
									Title = "OK",
									Icon = "check",
									Variant = "Primary",
									Callback = function()
									end,
								},
							},
						})
					end,
				})

				v27:Toggle({
					Title = "Anti Hit",
					Default = false,
					Callback = function(arg)
						flag5 = arg
						if arg then
							fn15()
							return
						end
					end,
				})
			end

			RunService.Heartbeat:Wait()
			v4:Space()
			local v27

			v27 = v4:Section({
				Title = "General Automation",
				ConfigFlagKey = "Auto",
				Icon = "bot",
				Box = true,
				BoxBorder = true,
				Opened = true,
			})

			v27:Dropdown({
				Title = "Select Auto",
				Values = {
					"Collect Coins",
					"Collect Flowers",
					"Plants Seed Box",
					"Collect Ammo",
					"Collect Diamond",
					"Plants Tree",
					"Auto Day",
				},
				Value = { "" },
				Multi = true,
				Callback = function(typeAuto)
					_G.TypeAuto = typeAuto
				end,
			})

			local ReplicatedStorage2
			ReplicatedStorage2 = game:GetService("ReplicatedStorage")
			local v28

			do
				local items3 = workspace:FindFirstChild("Items")
				local remoteEvents2 = ReplicatedStorage2:FindFirstChild("RemoteEvents")
				local requestConsumeItem
				local tbl3, fn14

				if remoteEvents2 then
					requestConsumeItem = ReplicatedStorage2.RemoteEvents:FindFirstChild("RequestConsumeItem")
				else
					requestConsumeItem = remoteEvents2
				end
				tbl3 = { ["Collect Coins"] = function(arg)
						if arg.Name ~= "Coin Stack" then
							return
						end

						if ReplicatedStorage2:FindFirstChild("RemoteEvents") then
							local requestCollectCoints = ReplicatedStorage2.RemoteEvents:FindFirstChild("RequestCollectCoints")

							if requestCollectCoints then
								pcall(function()
									requestCollectCoints:InvokeServer(arg)
								end)
							end
						end
					end }

				fn14 = function(arg)
					if arg.Name ~= "Seed Box" then
						return
					end

					if ReplicatedStorage2:FindFirstChild("RemoteEvents") then
						local requestPlantSeeds = ReplicatedStorage2.RemoteEvents:FindFirstChild("RequestPlantSeeds")

						if requestPlantSeeds then
							pcall(function()
								requestPlantSeeds:InvokeServer(arg)
							end)
						end
					end
				end

				tbl3["Plants Seed Box"] = fn14

				tbl3["Plants Tree"] = function(arg)
					if arg.Name == "Sapling" then
						if arg:FindFirstChild("HitBox") then
							if ReplicatedStorage2:FindFirstChild("RemoteEvents") then
								local requestPlantItem = ReplicatedStorage2.RemoteEvents:FindFirstChild("RequestPlantItem")

								if requestPlantItem then
									pcall(function()
										requestPlantItem:InvokeServer(arg, arg.HitBox.Position)
									end)
								end
							end

							return
						end
					end
				end

				tbl3["Collect Ammo"] = function(arg)
					if requestConsumeItem then
						if items3 then
							if arg:IsDescendantOf(items3) then
								if arg.Name:find("Ammo") then
									pcall(function()
										requestConsumeItem:InvokeServer(arg)
									end)

									return
								end
							end
						end
					end
				end

				tbl3["Collect Diamond"] = function(arg)
					if ReplicatedStorage2:FindFirstChild("RemoteEvents") then
						local requestTakeDiamonds = ReplicatedStorage2.RemoteEvents:FindFirstChild("RequestTakeDiamonds")

						if requestTakeDiamonds then
							if arg.Name == "Diamond" then
								pcall(function()
									requestTakeDiamonds:FireServer(arg)
								end)

								return
							end
						end
					end
				end

				v28 = tbl3
			end

			local fn14

			do
				local CollectionService = game:GetService("CollectionService")
				local requestPickFlower = ReplicatedStorage2:FindFirstChild("RemoteEvents") and ReplicatedStorage2.RemoteEvents:FindFirstChild("RequestPickFlower")
				local obj = setmetatable({}, { __mode = "k" })
				local obj2 = setmetatable({}, { __mode = "k" })

				local function fn15(arg)
					if arg:IsA("Model") then
						return arg:GetPivot().Position
					end

					if arg:IsA("BasePart") then
						return arg.Position
					end
					local basePart = arg:FindFirstChildWhichIsA("BasePart", true)

					if basePart then
						local position = basePart.Position
						if position then
							return position
						end
					end

					return nil
				end

				fn14 = function()
					if requestPickFlower then
						if requestPickFlower:IsA("RemoteFunction") then
							local character = localPlayer.Character

							if character then
								local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

								if humanoidRootPart then
									local now = os.clock()
									local v29 = nil
									local n11 = 40

									for _, v30 in ipairs(CollectionService:GetTagged("Flower")) do
										if v30.Name == "Flower" then
											if v30:IsDescendantOf(workspace) then
												if not obj[v30] then
													if (obj2[v30] or 0) <= now then
														local ok, result = pcall(fn15, v30)

														if ok then
															if result then
																local magnitude = (result - humanoidRootPart.Position).Magnitude

																if magnitude <= n11 then
																	v29 = v30
																	n11 = magnitude
																end
															end
														end
													end
												end
											end
										end
									end

									if v29 then
										local function fn16()
											return requestPickFlower:InvokeServer(v29)
										end

										local ok, result = pcall(fn16)

										if ok then
											if type(result) == "table" then
												if result.Success == true then
													obj[v29] = true
													return
												end
											end
										end

										obj2[v29] = os.clock() + 3
										return
									end
								end
							end

							return
						end

						return
					end
				end
			end

			game:GetService("VirtualInputManager")
			game:GetService("GuiService")
			local n9, v29, ReplicatedStorage3, items3, fn15

			do
				local playerGui = localPlayer:WaitForChild("PlayerGui")
				local remoteEvents2 = ReplicatedStorage:WaitForChild("RemoteEvents")
				local craftItem = remoteEvents2:FindFirstChild("CraftItem")
				local requestStartDraggingItem = remoteEvents2:FindFirstChild("RequestStartDraggingItem")
				local stopDraggingItem = remoteEvents2:FindFirstChild("StopDraggingItem")
				local requestBagStoreItem = remoteEvents2:FindFirstChild("RequestBagStoreItem")
				local equipItemHandle = remoteEvents2:FindFirstChild("EquipItemHandle")

				local tbl3 = {
					"Old Bed",
					"Crafting Bench 2",
					"Regular Bed",
					"Crafting Bench 3",
					"Good Bed",
					"Crafting Bench 4",
					"Giant Bed",
				}

				local tbl4 = { Coal = true, ["Fuel Canister"] = true, ["Oil Barrel"] = true, Biofuel = true }

				local tbl5 = {
					["Broken Fan"] = true,
					["Sheet Metal"] = true,
					Bolt = true,
					["Metal Chair"] = true,
					["Broken Microwave"] = true,
					["Old Car Engine"] = true,
					["Old Radio"] = true,
					WashingMachine = true,
					["Cultist Gem"] = true,
					Tyre = true,
					["Gem of the Forest Fragment"] = true,
					["UFO Junk"] = true,
					["UFO Component"] = true,
					Chair = true,
				}

				local function fn16()
					return typeof(sethiddenproperty) == "function"
				end

				local function fn17()
					return typeof(fireproximityprompt) == "function"
				end

				local function fn18()
					local character = localPlayer.Character

					if not character then
						character = localPlayer.CharacterAdded:Wait()
						if not character then
							return character
						end
					end

					return (character:WaitForChild("HumanoidRootPart", 5))
				end

				local function fn19()
					return Vector3.new(0, 19, 0)
				end

				local function fn20()
					local map = v23:FindFirstChild("Map")

					if map then
						local campground = map:FindFirstChild("Campground")

						if campground then
							local craftingBench = campground:FindFirstChild("CraftingBench")

							if craftingBench then
								local isModel = craftingBench:IsA("Model")
								local n11

								if isModel then
									isModel = craftingBench:GetPivot()

									if isModel then
										n11 = isModel.Position + Vector3.new(0, 12, 0)
										if n11 then
											return n11
										end
									elseif craftingBench:IsA("BasePart") then
										isModel = craftingBench.CFrame

										if isModel then
											n11 = isModel.Position + Vector3.new(0, 12, 0)
											if n11 then
												return n11
											end
										else
											isModel = craftingBench:FindFirstChildWhichIsA("BasePart")

											if isModel then
												isModel = isModel.CFrame

												if isModel then
													n11 = isModel.Position + Vector3.new(0, 12, 0)
													if n11 then
														return n11
													end
												end
											end
										end
									else
										isModel = craftingBench:FindFirstChildWhichIsA("BasePart")

										if isModel then
											isModel = isModel.CFrame

											if isModel then
												n11 = isModel.Position + Vector3.new(0, 12, 0)
												if n11 then
													return n11
												end
											end
										end
									end
								elseif craftingBench:IsA("BasePart") then
									isModel = craftingBench.CFrame

									if isModel then
										n11 = isModel.Position + Vector3.new(0, 12, 0)
										if n11 then
											return n11
										end
									else
										isModel = craftingBench:FindFirstChildWhichIsA("BasePart")

										if isModel then
											isModel = isModel.CFrame

											if isModel then
												n11 = isModel.Position + Vector3.new(0, 12, 0)
												if n11 then
													return n11
												end
											end
										end
									end
								else
									isModel = craftingBench:FindFirstChildWhichIsA("BasePart")

									if isModel then
										isModel = isModel.CFrame

										if isModel then
											n11 = isModel.Position + Vector3.new(0, 12, 0)
											if n11 then
												return n11
											end
										end
									end
								end

								return nil
							end
						end
					end

					return nil
				end

				local function fn21()
					local map = v23:FindFirstChild("Map")

					if map then
						local campground = map:FindFirstChild("Campground")

						if campground then
							local scrapper = campground:FindFirstChild("Scrapper")

							if scrapper then
								local pivot, n11

								if scrapper:IsA("Model") then
									pivot = scrapper:GetPivot()

									if pivot then
										n11 = pivot.Position + Vector3.new(0, 5, 0)
										if n11 then
											return n11
										end
									elseif scrapper:IsA("BasePart") then
										pivot = scrapper.CFrame

										if pivot then
											n11 = pivot.Position + Vector3.new(0, 5, 0)
											if n11 then
												return n11
											end
										else
											pivot = scrapper:FindFirstChildWhichIsA("BasePart")

											if pivot then
												pivot = pivot.CFrame

												if pivot then
													n11 = pivot.Position + Vector3.new(0, 5, 0)
													if n11 then
														return n11
													end
												end
											end
										end
									else
										pivot = scrapper:FindFirstChildWhichIsA("BasePart")

										if pivot then
											pivot = pivot.CFrame

											if pivot then
												n11 = pivot.Position + Vector3.new(0, 5, 0)
												if n11 then
													return n11
												end
											end
										end
									end
								elseif scrapper:IsA("BasePart") then
									pivot = scrapper.CFrame

									if pivot then
										n11 = pivot.Position + Vector3.new(0, 5, 0)
										if n11 then
											return n11
										end
									else
										pivot = scrapper:FindFirstChildWhichIsA("BasePart")

										if pivot then
											pivot = pivot.CFrame

											if pivot then
												n11 = pivot.Position + Vector3.new(0, 5, 0)
												if n11 then
													return n11
												end
											end
										end
									end
								else
									pivot = scrapper:FindFirstChildWhichIsA("BasePart")

									if pivot then
										pivot = pivot.CFrame

										if pivot then
											n11 = pivot.Position + Vector3.new(0, 5, 0)
											if n11 then
												return n11
											end
										end
									end
								end

								return nil
							end
						end
					end

					return nil
				end

				local function fn22()
					local map = v23:FindFirstChild("Map")

					if map then
						local campground = map:FindFirstChild("Campground")

						if campground then
							local craftingBench = campground:FindFirstChild("CraftingBench")

							if craftingBench then
								if craftingBench:IsA("Model") then
									return craftingBench:GetPivot()
								end

								if craftingBench:IsA("BasePart") then
									return craftingBench.CFrame
								end
								local basePart = craftingBench:FindFirstChildWhichIsA("BasePart")

								if basePart then
									local cFrame = basePart.CFrame
									if cFrame then
										return cFrame
									end
								end

								return nil
							end
						end
					end

					return nil
				end

				_G.AutoDayMoveItem = function(arg, arg2)
					if _G.AutoStart then
						if arg then
							if arg:IsDescendantOf(v23) then
								local handle

								if arg:IsA("Model") then
									local primaryPart = arg.PrimaryPart

									if primaryPart then
										handle = primaryPart
									else
										local basePart = arg:FindFirstChildWhichIsA("BasePart")

										if basePart then
											handle = basePart
										else
											handle = arg:FindFirstChild("Handle") or arg
										end
									end
								else
									handle = arg
								end

								if handle:IsA("BasePart") then
									if arg:IsA("Model") then
										if not arg.PrimaryPart then
											pcall(function()
												arg.PrimaryPart = handle
											end)
										end
									end

									if fn16() then
										pcall(function()
											if arg:IsDescendantOf(v23) then
												sethiddenproperty(handle, "NetworkOwnershipRule", Enum.NetworkOwnership.Manual)
												requestStartDraggingItem:FireServer(arg)

												if arg:IsA("Model") then
													arg:SetPrimaryPartCFrame(CFrame.new(arg2))
												else
													handle.CFrame = CFrame.new(arg2)
												end

												if arg:IsDescendantOf(v23) then
													stopDraggingItem:FireServer(arg)
													task.wait(0.2)

													pcall(function()
														sethiddenproperty(handle, "NetworkOwnershipRule", Enum.NetworkOwnership.Automatic)
													end)

													return
												end

												pcall(function()
													sethiddenproperty(handle, "NetworkOwnershipRule", Enum.NetworkOwnership.Automatic)
												end)

												return
											end
										end)

										return
									end

									return
								end

								return
							end
						end

						return
					end
				end

				local function fn23(arg)
					if _G.AutoStart then
						local position = arg.Position
						local v30 = _G
						v30.AutoDayStatus = "Expanding map..."
						v30.AutoDayExpanding = true

						task.spawn(function()
							local state = 1
							local v31, v32, i_1, __fic65, __fis65, __fit65, v33, i_0

							while true do
								if state == 1 then
									state = 2
								elseif state == 2 then
									while true do
										if _G.AutoDayExpanding and _G.AutoStart then
											v31 = fn19()
											v32 = fn21()
											local items4 = v23:FindFirstChild("Items")

											if items4 then
												local v34, v35, v36 = ipairs(items4:GetChildren())
												i_1 = geniter({}, v34, v35, v36)
												break
											else
												task.wait(0.75)
											end
										else
											return
										end
									end

									state = 3
								elseif state == 3 then
									local v34
									v34, v33 = __fit65(__fis65, __fic65)
									__fic65 = v34

									if v34 ~= nil and _G.AutoDayExpanding and _G.AutoStart then
										if v33.Name == "Log" or v33.Name == "Coal" then
											_G.AutoDayMoveItem(v33, v31)
											task.wait(0.03)
											state = 3
										elseif v33.Name == "Cultist Gem" then
											if v32 then
												local primaryPart

												if v33:IsA("Model") then
													primaryPart = v33.PrimaryPart

													if not primaryPart then
														primaryPart = v33:FindFirstChildWhichIsA("BasePart")

														if not primaryPart then
															primaryPart = v33
														end
													end
												else
													primaryPart = v33
												end
												if primaryPart:IsA("BasePart") and v33:IsDescendantOf(v23) then
													arg.CFrame = primaryPart.CFrame + Vector3.new(0, 5, 0)
													task.wait(1)

													if _G.AutoStart then
														if v33:IsDescendantOf(v23) then
															_G.AutoDayMoveItem(v33, v32)
														end
														task.wait(0.5)

														state = 3
													else
														state = 4
													end
												else
													state = 3
												end
											else
												state = 5
											end
										else
											state = 5
										end
									else
										state = 4
									end
								elseif state == 4 then
									i_1 = i_0
									task.wait(0.75)
									state = 2
								elseif state == 5 then
									if tbl5[v33.Name] or tbl4[v33.Name] then
										if v32 then
											_G.AutoDayMoveItem(v33, v32)
											task.wait(0.03)
											state = 3
										else
											state = 6
										end
									else
										state = 3
									end
								elseif state == 6 then
									local v34 = table.pack(i_1())

									if v34[1] then
										v33 = v34[3]

										if _G.AutoDayExpanding and _G.AutoStart then
											if v33.Name == "Log" or v33.Name == "Coal" then
												_G.AutoDayMoveItem(v33, v31)
												task.wait(0.03)
												state = 3
											elseif v33.Name == "Cultist Gem" then
												state = 5
											else
												if not tbl5[v33.Name] then
												end

												state = 6
											end
										else
											state = 4
										end
									else
										state = 4
									end
								end
							end
						end)

						local n11 = 0
						local n12 = 0

						if _G.AutoStart then
							local z = position.Z
							arg.CFrame = CFrame.new(position.X + n11 * math.cos(n12), 85, z + n11 * math.sin(n12))
							task.wait(0.05)
						end

						local v31 = _G
						v31.AutoDayExpanding = false
						v31.AutoDayStatus = "Map expand done"
						return position
					end

					return arg.Position
				end

				local function fn24(arg, arg2, arg3)
					if _G.AutoStart then
						local now = tick()

						while tick() - now < arg3 do
							if _G.AutoStart then
								if (arg.Position - arg2).Magnitude > 1 then
									arg.CFrame = CFrame.new(arg2)
								end

								task.wait(0.1)
								continue
							end

							return
						end

						if _G.AutoStart then
							if (arg.Position - arg2).Magnitude > 1 then
								arg.CFrame = CFrame.new(arg2)
								return
							end
							return
						end

						return
					end
				end

				local function fn25()
					if _G.AutoStart then
						if fn17() then
							_G.AutoDayStatus = "Opening chests..."
							local items4 = v23:FindFirstChild("Items")

							if items4 then
								local tbl6 = {}
								local v30, v31, v32 = pairs(items4:GetChildren())

								local i_1 = geniter({}, v30, v31, v32)

								for _, v33 in v30, v31, v32 do
									local exitTo = nil

									while true do
										if _G.AutoStart then
											if string.find(v33.Name, "Chest") then
												if v33.Name ~= "Stronghold Diamond Chest" then
													for _, descendant in pairs(v33:GetDescendants()) do
														if descendant:IsA("ProximityPrompt") then
															table.insert(tbl6, descendant)
														end
													end

													local v34 = table.pack(i_1())

													if v34[1] then
														v33 = v34[3]
														continue
													else
														exitTo = 2
														break
													end
												end
											end
										else
											exitTo = 1
										end
										break
									end

									if exitTo == 1 then
										return
									end

									if exitTo == 2 then
										break
									end
								end

								local i_0
								i_1 = i_0

								local v33, v34, v35 = ipairs(tbl6)

								i_1 = geniter({}, v33, v34, v35)

								for _, v36 in v33, v34, v35 do
									if _G.AutoStart then
										if v36 then
											if v36:IsA("ProximityPrompt") then
												if v36.Enabled then
													local function fn26()
														v36.HoldDuration = 0
														fireproximityprompt(v36, 1)
													end

													pcall(fn26)
													task.wait()
												end
											end
										end

										continue
									end

									return
								end

								return
							end

							return
						end

						return
					end
				end

				local function fn26()
					if _G.AutoStart then
						_G.AutoDayStatus = "Pulling items..."
						local items4 = v23:FindFirstChild("Items")

						if items4 then
							local v31 = fn19()
							local v32 = fn20()
							fn21()

							for _, child in ipairs(items4:GetChildren()) do
								if _G.AutoStart then
									if tbl4[child.Name] then
										_G.AutoDayMoveItem(child, v31)
									elseif child.Name ~= "Log" then
										if tbl5[child.Name] then
											if v32 then
												_G.AutoDayMoveItem(child, v32)
											end
										end
									elseif v32 then
										_G.AutoDayMoveItem(child, v32)
									end

									task.wait(0.03)
									continue
								end

								break
							end

							return
						end

						return
					end
				end

				local function fn27()
					if _G.AutoStart then
						_G.AutoDayStatus = "Collecting children..."
						local v30 = fn18()
						if v30 then
							local inventory2 = localPlayer:FindFirstChild("Inventory")

							if inventory2 then
								local v31, v32, v33 = ipairs(inventory2:GetChildren())
								local v34, v35 = v31(v32, v33)
								local v36 = nil
								local v37

								if v34 ~= nil then
									v37 = v35
								else
									v37 = v36
								end

								if v37 then
									local tbl6 = {}

									for _, child in ipairs(v23.Characters:GetChildren()) do
										if _G.AutoStart then
											if child:IsA("Model") then
												if child:GetAttribute("Lost") == true then
													if child.PrimaryPart then
														table.insert(tbl6, { Model = child, CFrame = child.PrimaryPart.CFrame })
													end
												end
											end

											continue
										end

										return
									end

									local v38 = fn22()

									for i, v39 in ipairs(tbl6) do
										if _G.AutoStart then
											_G.AutoDayStatus = "Collecting child " .. i .. "/" .. #tbl6 .. "..."

											local function fn28()
												v30.CFrame = v39.CFrame + Vector3.new(0, 3, 0)
											end

											pcall(fn28)
											task.wait(0.8)

											if _G.AutoStart then
												local function fn29()
													requestBagStoreItem:InvokeServer(v37, v39.Model)
												end

												pcall(fn29)
												task.wait(1.2)

												if _G.AutoStart then
													if v38 then
														v30.CFrame = v38 + Vector3.new(0, 12, 0)
													end

													task.wait(1.5)
													continue
												end

												return
											end

											return
										end

										return
									end

									return
								end
							end
						end

						return
					end
				end

				local function fn28()
					local interface = playerGui:FindFirstChild("Interface")

					if interface then
						interface = interface:FindFirstChild("CraftingTable")

						if interface then
							interface = interface:FindFirstChild("Materials")
							interface = interface and interface:FindFirstChild("GemAmount")
						end
					end

					local num = tonumber(interface and interface.Text)
					if num then
						return num
					end
					return 0
				end

				local function fn29()
					if _G.AutoStart then
						if craftItem then
							local v30 = fn28()
							local flag5 = v30 >= 3

							if not flag5 then
								_G.AutoDayStatus = "Low gems (" .. v30 .. "/3) — skipping Bench 4 + Giant Bed"
								fn4("Auto Day", "Only " .. v30 .. "/3 gems — Crafting Bench 4 and Giant Bed will be skipped.", "alert-triangle", 8)

								local function fn30()
									v:AddDialog("AutoDayGemWarning", {
										Title = "Gem shortage",
										Description = "You only have " .. v30 .. " / 3 Gem of the Forest fragments.\nCrafting Bench 4 and Giant Bed will be skipped. Beds will NOT be auto-placed.",
										AutoDismiss = true,
										OutsideClickDismiss = true,
										FooterButtons = {
											OK = {
												Title = "Got it",
												Variant = "Primary",
												Order = 1,
												Callback = function()
												end,
											},
										},
									})
								end

								pcall(fn30)
							end

							for _, v31 in ipairs(tbl3) do
								if _G.AutoStart then
									local fn30

									if not flag5 and (v31 == "Crafting Bench 4" or v31 == "Giant Bed") then
										_G.AutoDayStatus = "Skipping " .. v31 .. " (not enough gems)"
										task.wait(0.2)
									else
										_G.AutoDayStatus = "Crafting: " .. v31

										fn30 = function()
											craftItem:InvokeServer(v31)
										end

										if pcall(fn30) then
											task.wait(1)
										else
											_G.AutoDayStatus = "Failed to craft: " .. v31
											break
										end
									end
								else
									break
								end
							end

							if _G.AutoStart then
								_G.AutoDayStatus = "Crafting sequence done"
								return
							end
							return
						end

						_G.AutoDayStatus = "CraftItem remote not found"
						return
					end
				end

				local tbl6 = { "Strong Axe", "Poison Spear", "Spear", "Good Axe" }
				local requestHotbarItem = remoteEvents2:FindFirstChild("RequestHotbarItem")

				local function fn30()
					if _G.AutoStart then
						if fn17() then
							_G.AutoDayStatus = "Picking up weapon..."
							local v30 = fn18()
							if v30 then
								local items4 = v23:FindFirstChild("Items")

								if items4 then
									local v31, v32, v33 = ipairs(tbl6)

									local i_1 = geniter({}, v31, v32, v33)

									for _, v34 in v31, v32, v33 do
										if _G.AutoStart then
											local v35, v36, v37 = ipairs(items4:GetChildren())

											local i_2 = geniter({}, v35, v36, v37)

											for _, v38 in v35, v36, v37 do
												if _G.AutoStart then
													if v38.Name == v34 then
														if v38:IsDescendantOf(v23) then
															local handle

															if v38:IsA("Model") then
																local primaryPart = v38.PrimaryPart

																if primaryPart then
																	handle = primaryPart
																else
																	primaryPart = v38:FindFirstChildWhichIsA("BasePart")

																	if primaryPart then
																		handle = primaryPart
																	else
																		handle = v38:FindFirstChild("Handle") or v38
																	end
																end
															else
																handle = v38
															end

															local cFrame = v30.CFrame

															local function fn31()
																v30.CFrame = handle.CFrame + Vector3.new(0, 5, 0)
															end

															pcall(fn31)
															task.wait(0.5)

															if _G.AutoStart then
																if v38:IsDescendantOf(v23) then
																	task.wait(0.5)
																	if not _G.AutoStart then
																		return
																	end
																	local v39 = nil
																	local v40, v41, v42 = ipairs(v38:GetDescendants())
																	local i_3 = geniter({}, v40, v41, v42)
																	local t142_227_d1_1 = table.pack(i_3())

																	local v43, fn32, fn33

																	if t142_227_d1_1[1] then
																		local v44 = t142_227_d1_1[3]

																		while true do
																			if v44:IsA("ProximityPrompt") then
																				v39 = v44
																			else
																				local v45 = table.pack(i_3())
																				if v45[1] then
																					v44 = v45[3]
																					continue
																				end
																			end
																			break
																		end
																	end
																	i_3 = i_2

																	if v39 then
																		v43 = pcall

																		fn32 = function()
																			v39.HoldDuration = 0
																			fireproximityprompt(v39, 1)
																		end

																		v43(fn32)
																	elseif requestHotbarItem then
																		fn33 = function()
																			requestHotbarItem:InvokeServer(v38)
																		end

																		pcall(fn33)
																	end

																	task.wait(1)
																end

																if _G.AutoStart then
																	local function fn32()
																		v30.CFrame = cFrame
																	end

																	pcall(fn32)
																	local inventory2 = localPlayer:FindFirstChild("Inventory")

																	if inventory2 then
																		if inventory2:FindFirstChild(v34) then
																			if equipItemHandle then
																				pcall(function()
																					equipItemHandle:FireServer("FireAllClients", inventory2[v34])
																				end)

																				return
																			end

																			return
																		end
																	end

																	continue
																end

																return
															end

															return
														end

														continue
													end

													continue
												end

												return
											end

											i_2 = i_1

											continue
										end

										return
									end

									return
								end

								return
							end
						end

						return
					end
				end

				local function fn31()
					_G.AutoStart = false

					pcall(function()
						if Library then
							if Library.Toggles then
								if Library.Toggles["Auto Day"] then
									Library.Toggles["Auto Day"]:SetValue(false)
									return
								end
							end
						end

						if _G._AutoDayToggleRef then
							if _G._AutoDayToggleRef.SetValue then
								_G._AutoDayToggleRef:SetValue(false)
								return
							end
						end
					end)
				end

				local v30 = _G

				v30.AutoDayRun = function()
					local v31 = fn18()
					if not v31 then
						_G.AutoDayStatus = "No character"
						return
					end
					_G.AutoDayStatus = "Starting Auto Day..."
					local v32 = fn23(v31)
					if not _G.AutoStart then
						return
					end
					fn24(v31, v32, 3)
					if not _G.AutoStart then
						return
					end
					fn25()
					if not _G.AutoStart then
						return
					end
					fn30()
					if not _G.AutoStart then
						return
					end

					fn27()
					if not _G.AutoStart then
						return
					end
					_G.AutoDayStatus = "Final sweep + crafting..."
					local flag5 = false
					local flag6 = flag5

					local function fn32()
						fn29()
						flag5 = true
					end

					task.spawn(fn32)

					local function fn33()
						fn26()
						flag6 = true
					end

					task.spawn(fn33)

					if not flag5 then
						while true do
							if _G.AutoStart then
								task.wait(0.3)
								if flag5 then
									break
								end
								continue
							end

							return
						end
					end

					while true do
						if flag6 then
							if _G.AutoStart then
								_G.AutoDayStatus = "Auto Day complete!"
								fn4("Auto Day", "Sequence complete! Auto Day has been disabled.", "check", 8)
								task.wait(0.5)
								fn31()
								return
							end

							return
						else
							while true do
								if _G.AutoStart then
									task.wait(0.3)
									if flag5 then
										break
									end
								else
									return
								end
							end
						end
					end
				end

				v30.AutoToggleRef = v27:Toggle({
					Title = "Auto",
					Default = false,
					Callback = function(autoStart)
						_G.AutoStart = autoStart
						_G.AutoDayStatus = ""
						_G.AutoFlowerWorkerSerial = (_G.AutoFlowerWorkerSerial or 0) + 1
						local autoFlowerWorkerSerial = _G.AutoFlowerWorkerSerial

						if autoStart then
							task.spawn(function()
								while _G.AutoStart do
									if _G.AutoFlowerWorkerSerial == autoFlowerWorkerSerial then
										local v31 = pairs
										local typeAuto = _G.TypeAuto or {}
										local flag5 = false

										for _, v32 in v31(typeAuto) do
											if v32 ~= "Collect Flowers" then
												flag5 = false
											else
												flag5 = true
												break
											end
										end

										if flag5 then
											fn14()
											task.wait(0.12)
										else
											task.wait(0.5)
										end

										continue
									end

									break
								end
							end)

							task.spawn(function()
								local state = 1
								local i_1, flag5, v31, i_0, F_0, s_0, m_0, v32

								while true do
									if state == 1 then
										state = 2
									else
										if state == 2 then
											if _G.AutoStart then
												if _G.TypeAuto and #_G.TypeAuto > 0 then
													local v33, v34, v35 = pairs(_G.TypeAuto)

													i_1 = geniter({}, v33, v34, v35)
													flag5 = false
													local v36 = table.pack(i_1())

													if v36[1] then
														v31 = v36[3]
														state = 4
													else
														state = 3
													end
												else
													task.wait(1.5)
													state = 2
												end
											else
												return
											end
										else
											if state == 3 then
												i_1 = i_0

												if flag5 then
													if _G.AutoDayRun then
														_G.AutoDayRun()
													end

													task.wait(1.5)
													state = 2
												else
													state = 5
												end
											elseif state == 4 then
												if v31 ~= "Auto Day" then
													local v33 = table.pack(i_1())

													if v33[1] then
														v31 = v33[3]
														state = 4
													else
														i_1 = i_0

														state = 5
													end
												else
													flag5 = true
													state = 3
												end
											elseif state == 5 then
												local tbl7 = {
													["Collect Coins"] = "Coin Stack",
													["Plants Seed Box"] = "Seed Box",
													["Plants Tree"] = "Sapling",
													["Collect Diamond"] = "Diamond",
												}

												local v33, v34, v35 = pairs(_G.TypeAuto)

												i_1 = geniter({}, v33, v34, v35)

												for _, v36 in v33, v34, v35 do
													if v36 ~= "Collect Flowers" then
														local v37 = v28[v36]

														if not v37 then
															continue
														else
															local v38 = tbl7[v36]
															local name, fn32

															if v38 then
																local v39 = items:FindFirstChild(v38)

																local spawn_, fn33, exitTo3, exitTo2, v40, exitTo, v41

																if v39 then
																	spawn_ = task.spawn

																	fn33 = function()
																		if _G.AutoStart then
																			v37(v39)
																			return
																		end
																	end

																	exitTo3 = nil

																	while true do
																		spawn_(fn33)
																		exitTo2 = nil

																		while true do
																			local v42 = table.pack(i_1())

																			if v42[1] then
																				v40 = v42[3]
																				exitTo = nil

																				while true do
																					if v40 ~= "Collect Flowers" then
																						v37 = v28[v40]

																						if not v37 then
																							local v43 = table.pack(i_1())
																							if v43[1] then
																								v40 = v43[3]
																								continue
																							end
																						else
																							exitTo = 2
																							break
																						end
																					else
																						exitTo = 1
																					end
																					break
																				end

																				if exitTo == 1 then
																					exitTo2 = 1
																					break
																				elseif exitTo == 2 then
																					v41 = tbl7[v40]

																					if v41 then
																						v32 = items:FindFirstChild(v41)

																						if v32 then
																							exitTo2 = 3
																							break
																						else
																							continue
																						end
																					elseif v40 ~= "Collect Ammo" then
																						continue
																					else
																						exitTo2 = 2
																						break
																					end
																				end
																			end
																			break
																		end

																		if exitTo2 == 1 then
																			exitTo3 = 1
																			break
																		elseif exitTo2 == 2 then
																			exitTo3 = 2
																			break
																		elseif exitTo2 == 3 then
																			spawn_ = task.spawn

																			fn33 = function()
																				if _G.AutoStart then
																					v37(v32)
																					return
																				end
																			end

																			continue
																		end

																		break
																	end

																	if exitTo3 == 1 then
																		continue
																	elseif exitTo3 == 2 then
																		for _, child in ipairs(items:GetChildren()) do
																			name = child.Name

																			if name:find("Ammo") then
																				fn32 = function()
																					if _G.AutoStart then
																						v37(child)
																						return
																					end
																				end

																				task.spawn(fn32)
																			end
																		end

																		continue
																	end
																else
																	local exitTo5 = nil

																	while true do
																		local v42 = table.pack(i_1())

																		if v42[1] then
																			v40 = v42[3]
																			local exitTo4 = nil

																			while true do
																				if v40 ~= "Collect Flowers" then
																					v37 = v28[v40]

																					if not v37 then
																						local v43 = table.pack(i_1())
																						if v43[1] then
																							v40 = v43[3]
																							continue
																						end
																					else
																						exitTo4 = 2
																						break
																					end
																				else
																					exitTo4 = 1
																				end
																				break
																			end

																			if exitTo4 == 1 then
																				exitTo5 = 1
																				break
																			elseif exitTo4 == 2 then
																				v41 = tbl7[v40]

																				if v41 then
																					v32 = items:FindFirstChild(v41)

																					if v32 then
																						exitTo5 = 3
																						break
																					else
																						continue
																					end
																				elseif v40 ~= "Collect Ammo" then
																					continue
																				else
																					exitTo5 = 2
																					break
																				end
																			end
																		end
																		break
																	end

																	if exitTo5 == 1 then
																		continue
																	elseif exitTo5 == 2 then
																		for _, child in ipairs(items:GetChildren()) do
																			name = child.Name

																			if name:find("Ammo") then
																				fn32 = function()
																					if _G.AutoStart then
																						v37(child)
																						return
																					end
																				end

																				task.spawn(fn32)
																			end
																		end

																		continue
																	elseif exitTo5 == 3 then
																		spawn_ = task.spawn

																		fn33 = function()
																			if _G.AutoStart then
																				v37(v32)
																				return
																			end
																		end

																		exitTo3 = nil

																		while true do
																			spawn_(fn33)
																			exitTo2 = nil

																			while true do
																				local v42 = table.pack(i_1())

																				if v42[1] then
																					v40 = v42[3]
																					exitTo = nil

																					while true do
																						if v40 ~= "Collect Flowers" then
																							v37 = v28[v40]

																							if not v37 then
																								local v43 = table.pack(i_1())
																								if v43[1] then
																									v40 = v43[3]
																									continue
																								end
																							else
																								exitTo = 2
																								break
																							end
																						else
																							exitTo = 1
																						end
																						break
																					end

																					if exitTo == 1 then
																						exitTo2 = 1
																						break
																					elseif exitTo == 2 then
																						v41 = tbl7[v40]

																						if v41 then
																							v32 = items:FindFirstChild(v41)

																							if v32 then
																								exitTo2 = 3
																								break
																							else
																								continue
																							end
																						elseif v40 ~= "Collect Ammo" then
																							continue
																						else
																							exitTo2 = 2
																							break
																						end
																					end
																				end
																				break
																			end

																			if exitTo2 == 1 then
																				exitTo3 = 1
																				break
																			elseif exitTo2 == 2 then
																				exitTo3 = 2
																				break
																			elseif exitTo2 == 3 then
																				spawn_ = task.spawn

																				fn33 = function()
																					if _G.AutoStart then
																						v37(v32)
																						return
																					end
																				end

																				continue
																			end

																			break
																		end

																		if exitTo3 == 1 then
																			continue
																		elseif exitTo3 == 2 then
																			for _, child in ipairs(items:GetChildren()) do
																				name = child.Name

																				if name:find("Ammo") then
																					fn32 = function()
																						if _G.AutoStart then
																							v37(child)
																							return
																						end
																					end

																					task.spawn(fn32)
																				end
																			end

																			continue
																		end
																	end
																end
															else
																if v36 == "Collect Ammo" then
																	for _, child in ipairs(items:GetChildren()) do
																		name = child.Name

																		if name:find("Ammo") then
																			fn32 = function()
																				if _G.AutoStart then
																					v37(child)
																					return
																				end
																			end

																			task.spawn(fn32)
																		end
																	end

																	continue
																end

																continue
															end
														end
													else
														continue
													end

													break
												end

												i_1 = i_0

												task.wait(1.5)
												state = 2
											end
										end
									end
								end
							end)

							return
						end
					end,
				})

				v27:Toggle({
					Title = "Auto Revive Team(bandage)",
					Default = false,
					Callback = function(autoRevive)
						getgenv().AutoRevive = autoRevive

						if autoRevive then
							local localPlayer3 = game:GetService("Players").LocalPlayer
							local characters2 = workspace:WaitForChild("Characters", 9e9)

							task.spawn(function()
								while getgenv().AutoRevive do
									task.wait(1)
									local inventory2 = localPlayer3:FindFirstChild("Inventory")

									if inventory2 then
										if inventory2:FindFirstChild("Bandage") then
											for _, child in pairs(characters2:GetChildren()) do
												if string.find(child.Name, "Body") then
													if child:FindFirstChild("HumanoidRootPart") then
														local proximityAttachment = child.HumanoidRootPart:FindFirstChild("ProximityAttachment")

														if proximityAttachment then
															if proximityAttachment:FindFirstChild("ProximityInteraction") then
																fireproximityprompt(proximityAttachment.ProximityInteraction)
																task.wait(0.5)
															end
														end
													end
												end
											end
										end
									end
								end
							end)

							return
						end
					end,
				})

				v27:Space()

				v27:Toggle({
					Title = "Auto Grab Children",
					Default = false,
					Callback = function(autoGrabChildren)
						_G.AutoGrabChildren = autoGrabChildren
						getgenv().__FN99GrabChildrenRunId = (getgenv().__FN99GrabChildrenRunId or 0) + 1
						local fN99GrabChildrenRunId = getgenv().__FN99GrabChildrenRunId

						if autoGrabChildren then
							task.spawn(function()
								local ReplicatedStorage4 = game:GetService("ReplicatedStorage")
								local CollectionService = game:GetService("CollectionService")
								local tempStorage = ReplicatedStorage4:WaitForChild("TempStorage")
								local requestBagStoreItem2 = ReplicatedStorage4:WaitForChild("RemoteEvents"):WaitForChild("RequestBagStoreItem")
								local obj = setmetatable({}, { __mode = "k" })
								local tbl7 = {}

								local function fn32()
									local inventory2 = localPlayer:FindFirstChild("Inventory")

									if inventory2 then
										local n13 = -1
										local v31 = nil

										for _, child in ipairs(inventory2:GetChildren()) do
											if child:IsA("Model") then
												if not child:HasTag("ItemBag") then
													if child:GetAttribute("ToolName") ~= "Item Bag" then
														continue
													end
												end
											else
												continue
											end

											local n14 = tonumber(child:GetAttribute("Capacity")) or 0
											local itemBag = localPlayer:FindFirstChild("ItemBag")
											local n15

											if itemBag then
												n15 = #itemBag:GetChildren()
											else
												n15 = 0
											end

											local n16 = n14 - math.max(tonumber(child:GetAttribute("NumberItems")) or 0, n15)

											if n13 < n16 then
												n13 = n16
												v31 = child
											end
										end

										return 244300449, v31, n13
									end

									return 244300449, nil
								end

								local function fn33(arg)
									local isModel = arg:IsA("Model")

									if isModel then
										isModel = arg.Parent == v23:FindFirstChild("Characters")

										if isModel then
											isModel = arg:GetAttribute("CanBeBagged") == true

											if isModel then
												isModel = arg:GetAttribute("Lost") == true

												if not isModel then
													isModel = arg:GetAttribute("NPCType") == "Lost Child"
													if not isModel then
														return (CollectionService:HasTag(arg, "ChildNPC"))
													end
												end
											end
										end
									end

									return isModel
								end

								local function fn34(arg2)
									local primaryPart = arg2.PrimaryPart

									if not primaryPart then
										primaryPart = arg2:FindFirstChild("HumanoidRootPart")

										if not primaryPart then
											primaryPart = arg2:FindFirstChild("Head")
											if not primaryPart then
												return (arg2:FindFirstChildWhichIsA("BasePart"))
											end
										end
									end

									return primaryPart
								end

								local str = nil

								while _G.AutoGrabChildren do
									if getgenv().__FN99GrabChildrenRunId == fN99GrabChildrenRunId then
										local character = localPlayer.Character
										local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
										local characters2 = v23:FindFirstChild("Characters")
										local v31
										local v32, v33
										v32, v31, v33 = fn32()

										if humanoidRootPart then
											if not characters2 then
												task.wait(0.5)
											elseif not v31 then
												if str ~= "bag" then
													fn4("Auto Grab Children", "No item bag found in inventory.", "triangle-alert", 4)
													str = "bag"
												end

												task.wait(1)
											elseif v33 <= 0 then
												if str ~= "full" then
													fn4("Auto Grab Children", v31.Name .. " is full.", "triangle-alert", 4)
													str = "full"
												end

												task.wait(1)
											else
												local tbl8 = {}

												for _, child in ipairs(characters2:GetChildren()) do
													if fn33(child) then
														if not obj[child] then
															local v34 = fn34(child)

															if v34 then
																if v34:IsA("BasePart") then
																	table.insert(tbl8, {
																		Model = child,
																		Part = v34,
																		Distance = (v34.Position - humanoidRootPart.Position).Magnitude,
																	})
																end
															end
														end
													end
												end

												local function fn35(arg, arg2)
													return arg.Distance < arg2.Distance
												end

												table.sort(tbl8, fn35)
												local v34 = tbl8[1]

												if not v34 then
													local tbl9 = {}
													local itemBag = localPlayer:FindFirstChild("ItemBag")

													if itemBag then
														for _, child in ipairs(itemBag:GetChildren()) do
															local attribute = child:GetAttribute("KidId")

															if attribute then
																tbl9[attribute] = true
															end
														end
													end

													for _, child in ipairs(characters2:GetChildren()) do
														local attribute = child:GetAttribute("KidId")

														if attribute then
															tbl9[attribute] = true
														end
													end

													local landmarks = v23:FindFirstChild("Map") and v23.Map:FindFirstChild("Landmarks")
													local v35 = nil

													if landmarks then
														local huge = math.huge
														v35 = nil

														for _, child in ipairs(landmarks:GetChildren()) do
															local attribute = child:GetAttribute("KidId")

															if attribute then
																local n15 = tbl7[attribute] or 0

																if not tbl9[attribute] then
																	if os.clock() - n15 >= 1.5 then
																		if n15 < huge then
																			huge = n15
																			v35 = child
																		end
																	end
																end
															end
														end

														if v35 then
															tbl7[v35:GetAttribute("KidId")] = os.clock()
															local cFrame = humanoidRootPart.CFrame
															local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
															local assemblyAngularVelocity = humanoidRootPart.AssemblyAngularVelocity
															local position = v35:GetPivot().Position

															local function fn36()
																localPlayer:RequestStreamAroundAsync(position, 3)
															end

															pcall(fn36)

															if _G.AutoGrabChildren then
																if getgenv().__FN99GrabChildrenRunId == fN99GrabChildrenRunId then
																	if humanoidRootPart.Parent then
																		humanoidRootPart.CFrame = CFrame.new(position + Vector3.new(0, 5, 0))
																		humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
																		humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
																		task.wait(0.2)

																		if humanoidRootPart.Parent then
																			humanoidRootPart.CFrame = cFrame
																			humanoidRootPart.AssemblyLinearVelocity = assemblyLinearVelocity
																			humanoidRootPart.AssemblyAngularVelocity = assemblyAngularVelocity
																		end
																	end
																end
															end

															task.wait(0.2)
														else
															task.wait(0.5)
														end
													else
														task.wait(0.5)
														str = nil
														continue
													end
												else
													local model = v34.Model
													local cFrame = humanoidRootPart.CFrame
													local parent = model.Parent
													local flag5 = false

													if pcall(function()
														humanoidRootPart.CFrame = v34.Part.CFrame + Vector3.new(0, 3, 0)
														task.wait(0.45)

														if _G.AutoGrabChildren then
															if getgenv().__FN99GrabChildrenRunId == fN99GrabChildrenRunId and model:IsDescendantOf(v23) then
																if model.PrimaryPart then
																	model.PrimaryPart.AssemblyLinearVelocity = Vector3.zero
																end

																model.Parent = tempStorage
																local response = requestBagStoreItem2:InvokeServer(v31, model)
																flag5 = type(response) == "table" and response.Success == true
																return
															end

															return
														end
													end) then
														if not flag5 then
															if model.Parent == tempStorage then
																model.Parent = parent
															end
														end
													elseif model.Parent == tempStorage then
														model.Parent = parent
													end

													local wait, n15

													if humanoidRootPart.Parent then
														humanoidRootPart.CFrame = cFrame

														if flag5 then
															obj[model] = true
															fn4("Grabbed Lost Child", model.Name .. " → " .. v31.Name, "check", 2)
															wait = task.wait

															if flag5 then
																n15 = 0.35
															else
																n15 = 0.8
															end
														else
															wait = task.wait
															n15 = 0.8
															wait(n15)
															str = nil
															continue
														end
													elseif flag5 then
														obj[model] = true
														fn4("Grabbed Lost Child", model.Name .. " → " .. v31.Name, "check", 2)
														wait = task.wait

														if flag5 then
															n15 = 0.35
														else
															n15 = 0.8
															wait(n15)
															str = nil
															continue
														end
													else
														wait = task.wait
														n15 = 0.8
														wait(n15)
														str = nil
														continue
													end

													wait(n15)
												end
												str = nil
											end

											continue
										end

										task.wait(0.5)
										continue
									end

									break
								end
							end)

							return
						end
					end,
				})

				v27:Space()
				v4:Space()

				v29 = v4:Section({
					Title = "Resource Processing",
					ConfigFlagKey = "Auto",
					Icon = "factory",
					Box = true,
					BoxBorder = true,
					Opened = true,
				})

				ReplicatedStorage3 = game:GetService("ReplicatedStorage")
				local remoteEvents3 = ReplicatedStorage3:WaitForChild("RemoteEvents")
				items3 = workspace:WaitForChild("Items")

				fn15 = function(arg, arg2, arg3)
					if remoteEvents3 then
						if remoteEvents3:FindFirstChild("RequestStartDraggingItem") then
							local tbl7 = {}

							for _, v31 in ipairs(arg) do
								tbl7[v31] = true
							end

							for _, child in ipairs(items3:GetChildren()) do
								if child:IsA("Model") then
									if tbl7[child.Name] then
										local primaryPart = child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart")
										local particleEmitter = child:FindFirstChild("ParticleEmitter", true)

										if primaryPart then
											primaryPart = not particleEmitter

											if particleEmitter then
												if particleEmitter.Enabled ~= false then
													continue
												end
											end
										else
											continue
										end

										if arg3 then
											pcall(function()
												remoteEvents3.RequestStartDraggingItem:FireServer(child)
											end)

											child:SetPrimaryPartCFrame(arg2)
											task.wait()
										end
									end
								end
							end

							return
						end

						return
					end
				end

				v30.AutoFuelB = { "Log", "Coal", "Oil Barrel", "Fuel Canister", "Biofuel" }
				v30.AutoFuel = false

				v29:Dropdown({
					Title = "Choose Fuel",
					Values = { "Log", "Coal", "Oil Barrel", "Fuel Canister", "Biofuel" },
					Multi = true,
					AllowNone = true,
					Value = v30.AutoFuelB,
					Callback = function(autoFuelB)
						_G.AutoFuelB = autoFuelB
					end,
				})

				v29:Toggle({
					Title = "Auto Fuel",
					Default = false,
					Callback = function(autoFuel)
						_G.AutoFuel = autoFuel

						if autoFuel then
							task.spawn(function()
								while _G.AutoFuel do
									local tbl7 = {}

									for _, v31 in ipairs(_G.AutoFuelB) do
										tbl7[v31] = true
									end

									for _, child in ipairs(items3:GetChildren()) do
										if child:IsA("Model") then
											if tbl7[child.Name] then
												local primaryPart = child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart")
												local particleEmitter = child:FindFirstChild("ParticleEmitter", true)

												if primaryPart then
													if particleEmitter then
														if particleEmitter.Enabled ~= false then
															continue
														end
													end

													if _G.AutoFuel then
														local function fn32()
															remoteEvents3.RequestStartDraggingItem:FireServer(child)
														end

														pcall(fn32)
														child:SetPrimaryPartCFrame(CFrame.new(0, 18, 0))
														task.wait()
													end
												end
											end
										end
									end

									task.wait(0.5)
								end
							end)

							return
						end
					end,
				})

				v29:Space()
				v30.AutoFood = false
				local tbl7 = { "Steak", "Morsel" }

				v29:Toggle({
					Title = "Auto Cook",
					Default = false,
					Callback = function(autoFood)
						_G.AutoFood = autoFood

						if autoFood then
							task.spawn(function()
								while _G.AutoFood do
									local autoFood2 = _G.AutoFood
									fn15(tbl7, CFrame.new(0, 18, 0), autoFood2)
									task.wait(0.5)
								end
							end)

							return
						end
					end,
				})

				v29:Space()
				v30.AutoScrapperH = false

				local tbl8 = {
					"Log",
					"Chair",
					"Broken Fan",
					"Sheet Metal",
					"Bolt",
					"Metal Chair",
					"Broken Microwave",
					"Old Car Engine",
					"Old Radio",
					"Washing Machine",
					"Cultist Gem",
					"Tyre",
					"UFO Junk",
					"UFO Component",
				}

				local autoScrapper = {}
				local v31, v32, v33 = ipairs(tbl8)

				i_1 = geniter({}, v31, v32, v33)

				for _, v34 in v31, v32, v33 do
					if v34 ~= "Log" then
						table.insert(autoScrapper, v34)
					end
				end

				_G.AutoScrapper = autoScrapper

				local function fn32(autoScrapper2)
					_G.AutoScrapper = autoScrapper2
				end

				v29:Dropdown({
					Title = "Choose Scrapper",
					Values = tbl8,
					Multi = true,
					AllowNone = true,
					Value = autoScrapper,
					Callback = fn32,
				})

				v29:Toggle({
					Title = "Auto Scrapper",
					Default = false,
					Callback = function(autoScrapperH)
						_G.AutoScrapperH = autoScrapperH

						if autoScrapperH then
							task.spawn(function()
								while _G.AutoScrapperH do
									local scrapper = workspace.Map.Campground:FindFirstChild("Scrapper")
									local cframe

									if scrapper then
										local basePart = scrapper:FindFirstChildWhichIsA("BasePart")

										if basePart then
											cframe = basePart.CFrame * CFrame.new(0, 18, 0) or CFrame.new()
										else
											cframe = CFrame.new()
										end
									else
										cframe = CFrame.new()
									end

									local tbl9 = {}

									for _, v34 in ipairs(_G.AutoScrapper) do
										tbl9[v34] = true
									end

									for _, child in ipairs(items3:GetChildren()) do
										if child:IsA("Model") then
											if tbl9[child.Name] then
												local primaryPart = child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart")
												local particleEmitter = child:FindFirstChild("ParticleEmitter", true)

												if primaryPart then
													if particleEmitter then
														if particleEmitter.Enabled ~= false then
															continue
														end
													end

													if _G.AutoScrapperH then
														local function fn33()
															remoteEvents3.RequestStartDraggingItem:FireServer(child)
														end

														pcall(fn33)
														child:SetPrimaryPartCFrame(cframe)
														task.wait()
													end
												end
											end
										end
									end

									task.wait(0.6)
								end
							end)

							return
						end
					end,
				})
			end

			v29:Space()
			local tbl3 = { "Cultist", "Crossbow Cultist", "Hologram Emitter" }

			v29:Toggle({
				Title = "Auto Sacrifice",
				Default = false,
				Callback = function(autoSacrifice)
					_G.AutoSacrifice = autoSacrifice

					if autoSacrifice then
						task.spawn(function()
							local n10 = v23:WaitForChild("Map"):WaitForChild("Landmarks"):WaitForChild("Volcano"):WaitForChild("Functional"):WaitForChild("Ground").CFrame + Vector3.new(0, 20, 0)

							while _G.AutoSacrifice do
								fn15(tbl3, n10, _G.AutoSacrifice)
								task.wait(0.8)
							end
						end)

						return
					end
				end,
			})

			local v30
			v30 = ReplicatedStorage3
			v4:Space()

			local v31 = v4:Section({
				Title = "Hunger",
				ConfigFlagKey = "Auto",
				Icon = "utensils",
				Box = true,
				BoxBorder = true,
				Opened = true,
			})

			_G.TypeFoodToFill = "Carrot"

			v31:Dropdown({
				Title = "Select Food to Fill Hunger",
				Values = { "Carrot", "Berry", "Cooked Morsel", "Cooked Steak" },
				Value = "Carrot",
				Callback = function(typeFoodToFill)
					_G.TypeFoodToFill = typeFoodToFill
				end,
			})

			hunger = 150

			v31:Slider({
				Title = "Hunger Threshold",
				Step = 1,
				Value = { Min = 1, Max = 200, Default = 100 },
				Callback = function(arg)
					hunger = tonumber(arg)
				end,
			})

			_G.AutoEat = false

			v31:Toggle({
				Title = "Auto Eat",
				Default = false,
				Callback = function(autoEat)
					_G.AutoEat = autoEat

					if autoEat then
						task.spawn(function()
							local requestConsumeItem = v30.RemoteEvents.RequestConsumeItem
							local requestStartDraggingItem = v30.RemoteEvents.RequestStartDraggingItem
							local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

							local function fn16(arg)
								if humanoidRootPart then
									if not arg.PrimaryPart then
										if not arg:FindFirstChildWhichIsA("BasePart") then
											return 307754205
										end
									end

									arg:PivotTo(humanoidRootPart.CFrame + Vector3.new(0, 3, 0))

									while arg:IsDescendantOf(v23) do
										local function fn17()
											requestStartDraggingItem:FireServer(arg)
										end

										pcall(fn17)

										local function fn18()
											requestConsumeItem:InvokeServer(arg)
										end

										pcall(fn18)
										task.wait(0.05)
										local v32 = arg:IsDescendantOf(v23)
										local flag5 = not v32

										if v32 then
											flag5 = (localPlayer:GetAttribute("Hunger") or 0) >= 200
										end

										if not flag5 then
											continue
										end
										break
									end

									return 307754205
								end

								return 307754205
							end

							while _G.AutoEat do
								if (localPlayer:GetAttribute("Hunger") or 0) <= tonumber(hunger) then
									for _, child in ipairs(items3:GetChildren()) do
										if child.Name == _G.TypeFoodToFill then
											if child:IsA("Model") then
												fn16(child)
												break
											end
										end
									end
								end

								task.wait(0.3)
							end
						end)

						return
					end
				end,
			})

			v31:Space()

			do
				local v32 = v4:Section({
					Title = "Minigames",
					ConfigFlagKey = "Other",
					Icon = "ellipsis",
					Box = true,
					BoxBorder = true,
					Opened = true,
				})

				v32:Space()

				local function fn16(arg, arg2)
					if type(getgc) == "function" then
						local ok, result = pcall(getgc, true)

						if ok then
							if type(result) == "table" then
								for _, v33 in ipairs(result) do
									if type(v33) ~= "table" then
										continue
									end
									local value = rawget(v33, "RealModel")
									if typeof(value) ~= "Instance" or value:GetAttribute("ToolName") ~= arg then
										continue
									end

									if arg2(v33) then
										return v33
									end
								end

								return nil
							end
						end
					end

					return nil
				end

				v32:Toggle({
					Title = "Instant Catch Fish",
					Flag = "Main_Other_Toggle_100_Catch_fish",
					Default = false,
					Callback = function(autoCatchFishing)
						_G.AutoCatchFishing = autoCatchFishing
						local genv2 = getgenv()
						local fishingCatchFrame, fN99InstantFishingRunId, fn17

						if genv2.__FN99InstantFishingConnection then
							pcall(function()
								genv2.__FN99InstantFishingConnection:Disconnect()
							end)

							genv2.__FN99InstantFishingConnection = nil

							if autoCatchFishing then
								fishingCatchFrame = localPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("FishingCatchFrame")
								local fN99InstantFishingRunId2 = genv2.__FN99InstantFishingRunId or 0
								fN99InstantFishingRunId = fN99InstantFishingRunId2 + 1
								genv2.__FN99InstantFishingRunId = fN99InstantFishingRunId

								fn17 = function()
									task.spawn(function()
										local timingBar = fishingCatchFrame:FindFirstChild("TimingBar")

										if timingBar then
											local successArea = timingBar:FindFirstChild("SuccessArea")

											if successArea then
												successArea.Size = UDim2.new(1, 0, 1, 0)
												successArea.Position = UDim2.new(0, 0, 0, 0)
												game:GetService("RunService").RenderStepped:Wait()
											end
										end

										local s_1 = 1
										local F_1 = 60
										local i_1 = 1 - s_1
										i_1 += s_1

										if _G.AutoCatchFishing then
											if genv2.__FN99InstantFishingRunId == fN99InstantFishingRunId then
												if fishingCatchFrame.Visible then
													local function fn18(arg)
														local flag5 = rawget(arg, "State") == "Fishing"

														if flag5 then
															flag5 = type(rawget(arg, "CatchGoal")) == "number"

															if flag5 then
																flag5 = type(rawget(arg, "CatchProgress")) == "number"
																if flag5 then
																	return rawget(arg, "HookedItem") ~= nil
																end
															end
														end

														return flag5
													end

													while true do
														local fishingRod = fn16("Fishing Rod", fn18)

														if fishingRod then
															fishingRod.CatchProgress = math.max(0, fishingRod.CatchGoal - 1)
															fishingRod.AlreadyClickedThisPass = false
															local v33 = getmetatable(fishingRod)
															local value = rawget(fishingRod, "Pull") or type(v33) == "table" and rawget(v33, "Pull")
															if type(value) == "function" then
																pcall(value, fishingRod)
															end
															return
														else
															task.wait()
															i_1 += s_1

															if i_1 <= F_1 then
																if _G.AutoCatchFishing then
																	if genv2.__FN99InstantFishingRunId == fN99InstantFishingRunId then
																		if fishingCatchFrame.Visible then
																			fn18 = function(arg)
																				local flag5 = rawget(arg, "State") == "Fishing"

																				if flag5 then
																					flag5 = type(rawget(arg, "CatchGoal")) == "number"

																					if flag5 then
																						flag5 = type(rawget(arg, "CatchProgress")) == "number"
																						if flag5 then
																							return rawget(arg, "HookedItem") ~= nil
																						end
																					end
																				end

																				return flag5
																			end

																			continue
																		end

																		return
																	end
																end

																return
															end

															break
														end
													end

													return
												end

												return
											end

											return
										end
									end)
								end

								genv2.__FN99InstantFishingConnection = fishingCatchFrame:GetPropertyChangedSignal("Visible"):Connect(function()
									if fishingCatchFrame.Visible then
										if _G.AutoCatchFishing then
											fn17()
											return
										end
									end
								end)

								if fishingCatchFrame.Visible then
									fn17()
									return
								end
								return
							end
						elseif autoCatchFishing then
							fishingCatchFrame = localPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("FishingCatchFrame")
							fN99InstantFishingRunId = (genv2.__FN99InstantFishingRunId or 0) + 1
							genv2.__FN99InstantFishingRunId = fN99InstantFishingRunId

							fn17 = function()
								task.spawn(function()
									local timingBar = fishingCatchFrame:FindFirstChild("TimingBar")

									if timingBar then
										local successArea = timingBar:FindFirstChild("SuccessArea")

										if successArea then
											successArea.Size = UDim2.new(1, 0, 1, 0)
											successArea.Position = UDim2.new(0, 0, 0, 0)
											game:GetService("RunService").RenderStepped:Wait()
										end
									end

									local s_1 = 1
									local F_1 = 60
									local i_1 = 1 - s_1
									i_1 += s_1

									if _G.AutoCatchFishing then
										if genv2.__FN99InstantFishingRunId == fN99InstantFishingRunId then
											if fishingCatchFrame.Visible then
												local function fn18(arg)
													local flag5 = rawget(arg, "State") == "Fishing"

													if flag5 then
														flag5 = type(rawget(arg, "CatchGoal")) == "number"

														if flag5 then
															flag5 = type(rawget(arg, "CatchProgress")) == "number"
															if flag5 then
																return rawget(arg, "HookedItem") ~= nil
															end
														end
													end

													return flag5
												end

												while true do
													local fishingRod = fn16("Fishing Rod", fn18)

													if fishingRod then
														fishingRod.CatchProgress = math.max(0, fishingRod.CatchGoal - 1)
														fishingRod.AlreadyClickedThisPass = false
														local v33 = getmetatable(fishingRod)
														local value = rawget(fishingRod, "Pull") or type(v33) == "table" and rawget(v33, "Pull")
														if type(value) == "function" then
															pcall(value, fishingRod)
														end
														return
													else
														task.wait()
														i_1 += s_1

														if i_1 <= F_1 then
															if _G.AutoCatchFishing then
																if genv2.__FN99InstantFishingRunId == fN99InstantFishingRunId then
																	if fishingCatchFrame.Visible then
																		fn18 = function(arg)
																			local flag5 = rawget(arg, "State") == "Fishing"

																			if flag5 then
																				flag5 = type(rawget(arg, "CatchGoal")) == "number"

																				if flag5 then
																					flag5 = type(rawget(arg, "CatchProgress")) == "number"
																					if flag5 then
																						return rawget(arg, "HookedItem") ~= nil
																					end
																				end
																			end

																			return flag5
																		end

																		continue
																	end

																	return
																end
															end

															return
														end

														break
													end
												end

												return
											end

											return
										end

										return
									end
								end)
							end

							genv2.__FN99InstantFishingConnection = fishingCatchFrame:GetPropertyChangedSignal("Visible"):Connect(function()
								if fishingCatchFrame.Visible then
									if _G.AutoCatchFishing then
										fn17()
										return
									end
								end
							end)

							if fishingCatchFrame.Visible then
								fn17()
								return
							end
							return
						end
					end,
				})

				v32:Toggle({
					Title = "Instant Taming Minigame",
					Flag = "Main_Other_Toggle_100_Successful_Taming_Flute",
					Default = false,
					Callback = function(autoTamingFlute)
						_G.AutoTamingFlute = autoTamingFlute
						local genv2 = getgenv()
						local tamingFluteFrame, fN99InstantTamingRunId, fn17

						if genv2.TamingConnection then
							pcall(function()
								genv2.TamingConnection:Disconnect()
							end)

							genv2.TamingConnection = nil

							if autoTamingFlute then
								tamingFluteFrame = localPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("TamingFluteFrame")
								local fN99InstantTamingRunId2 = genv2.__FN99InstantTamingRunId or 0
								fN99InstantTamingRunId = fN99InstantTamingRunId2 + 1
								genv2.__FN99InstantTamingRunId = fN99InstantTamingRunId

								fn17 = function()
									task.spawn(function()
										local s_1 = 1
										local F_1 = 60
										local i_1 = 1 - s_1
										i_1 += s_1

										if _G.AutoTamingFlute then
											if genv2.__FN99InstantTamingRunId == fN99InstantTamingRunId then
												if tamingFluteFrame.Visible then
													local function fn18(arg)
														local flag5 = rawget(arg, "TamingMinigameActive") == true

														if flag5 then
															flag5 = rawget(arg, "CurrentAnimalTaming") ~= nil
															if flag5 then
																return type(rawget(arg, "TamingTime")) == "number"
															end
														end

														return flag5
													end

													while true do
														local tamingFlute = fn16("Taming Flute", fn18)

														if tamingFlute then
															tamingFlute.TamingTime = 50
															return
														else
															task.wait()
															i_1 += s_1

															if i_1 <= F_1 then
																if _G.AutoTamingFlute then
																	if genv2.__FN99InstantTamingRunId == fN99InstantTamingRunId then
																		if tamingFluteFrame.Visible then
																			fn18 = function(arg)
																				local flag5 = rawget(arg, "TamingMinigameActive") == true

																				if flag5 then
																					flag5 = rawget(arg, "CurrentAnimalTaming") ~= nil
																					if flag5 then
																						return type(rawget(arg, "TamingTime")) == "number"
																					end
																				end

																				return flag5
																			end

																			continue
																		end

																		return
																	end
																end

																return
															end

															break
														end
													end

													return
												end

												return
											end

											return
										end
									end)
								end

								genv2.TamingConnection = tamingFluteFrame:GetPropertyChangedSignal("Visible"):Connect(function()
									if tamingFluteFrame.Visible then
										if _G.AutoTamingFlute then
											fn17()
											return
										end
									end
								end)

								if tamingFluteFrame.Visible then
									fn17()
									return
								end
								return
							end
						elseif autoTamingFlute then
							tamingFluteFrame = localPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("TamingFluteFrame")
							fN99InstantTamingRunId = (genv2.__FN99InstantTamingRunId or 0) + 1
							genv2.__FN99InstantTamingRunId = fN99InstantTamingRunId

							fn17 = function()
								task.spawn(function()
									local s_1 = 1
									local F_1 = 60
									local i_1 = 1 - s_1
									i_1 += s_1

									if _G.AutoTamingFlute then
										if genv2.__FN99InstantTamingRunId == fN99InstantTamingRunId then
											if tamingFluteFrame.Visible then
												local function fn18(arg)
													local flag5 = rawget(arg, "TamingMinigameActive") == true

													if flag5 then
														flag5 = rawget(arg, "CurrentAnimalTaming") ~= nil
														if flag5 then
															return type(rawget(arg, "TamingTime")) == "number"
														end
													end

													return flag5
												end

												while true do
													local tamingFlute = fn16("Taming Flute", fn18)

													if tamingFlute then
														tamingFlute.TamingTime = 50
														return
													else
														task.wait()
														i_1 += s_1

														if i_1 <= F_1 then
															if _G.AutoTamingFlute then
																if genv2.__FN99InstantTamingRunId == fN99InstantTamingRunId then
																	if tamingFluteFrame.Visible then
																		fn18 = function(arg)
																			local flag5 = rawget(arg, "TamingMinigameActive") == true

																			if flag5 then
																				flag5 = rawget(arg, "CurrentAnimalTaming") ~= nil
																				if flag5 then
																					return type(rawget(arg, "TamingTime")) == "number"
																				end
																			end

																			return flag5
																		end

																		continue
																	end

																	return
																end
															end

															return
														end

														break
													end
												end

												return
											end

											return
										end

										return
									end
								end)
							end

							genv2.TamingConnection = tamingFluteFrame:GetPropertyChangedSignal("Visible"):Connect(function()
								if tamingFluteFrame.Visible then
									if _G.AutoTamingFlute then
										fn17()
										return
									end
								end
							end)

							if tamingFluteFrame.Visible then
								fn17()
								return
							end
							return
						end
					end,
				})

				v32:Button({
					Title = "Instant Complete 3 Minigame Maze",
					Locked = false,
					Callback = function()
						local ReplicatedStorage4 = game:GetService("ReplicatedStorage")
						local carnivalCompleteBasketballGaller = ReplicatedStorage4:FindFirstChild("RemoteEvents") and ReplicatedStorage4.RemoteEvents:FindFirstChild("CarnivalCompleteBasketballGallery")
						local map = workspace:FindFirstChild("Map")

						if map then
							map = workspace.Map:FindFirstChild("Landmarks")

							if map then
								map = map:FindFirstChild("Halloween Carnival")
								map = map and map:FindFirstChild("Games")
							end
						end

						if carnivalCompleteBasketballGaller then
							if map then
								for _, v33 in ipairs({ "Basketball Hoop", "Ring Toss", "Shooting Gallery", "Maze Entrance" }) do
									local v34 = map:FindFirstChild(v33)

									if v34 then
										pcall(function()
											carnivalCompleteBasketballGaller:FireServer(v34)
										end)

										task.wait(0.2)
									end
								end

								return
							end
						end
					end,
				})
			end

			RunService.Heartbeat:Wait()
			v4:Space()

			do
				local v32 = v4:Section({
					Title = "Chest Tools",
					ConfigFlagKey = "Chest",
					Icon = "lock",
					Box = true,
					BoxBorder = true,
					Opened = true,
				})

				local tbl4 = {}
				local tbl5 = {}
				local v33 = nil
				_G.AutoOpenAllChests = false

				local function fn16(arg, arg2)
					if #arg ~= #arg2 then
						return true
					end
					local s_1 = 1
					local F_1 = #arg + 0
					local i_1 = 1 - s_1

					while true do
						i_1 += s_1

						if i_1 <= F_1 then
							local v34 = i_1
							if arg[v34] ~= arg2[v34] then
								return true
							end
						else
							break
						end
					end

					return false
				end

				local function fn17()
					local items4 = workspace:FindFirstChild("Items")

					if items4 then
						local tbl6 = {}
						local tbl7 = {}
						local tbl8 = {}
						local children = items4:GetChildren()
						local v34, v35, v36 = ipairs(children)

						local i_1 = geniter({}, v34, v35, v36)

						for k, v37 in v34, v35, v36 do
							if v37:IsA("Model") then
								if v37.Name:find("Chest") then
									for _, descendant in pairs(v37:GetDescendants()) do
										if descendant:IsA("ProximityPrompt") then
											local name = v37.Name
											tbl8[name] = (tbl8[name] or 0) + 1
											local str = name .. " (" .. tbl8[name] .. ")"
											table.insert(tbl6, str)
											tbl7[str] = v37
											break
										end
									end
								end
							end

							if k % 40 == 0 then
								task.wait()
							end
						end

						table.sort(tbl6)

						if fn16(tbl4, tbl6) then
							tbl4 = tbl6
							tbl5 = tbl7

							if v33 then
								v33:Refresh(tbl4)
								if #tbl4 > 0 then
									v33:Select(tbl4[1])
									return
								end
								v33:Select("None")
								return
							end
						end

						return
					end
				end

				task.spawn(function()
					while not v.Destroyed do
						task.wait(20)
						fn17()
					end
				end)

				local function fn18(chestV)
					_G.ChestV = chestV
				end

				v33 = v32:Dropdown({
					Title = "Choose Chest To Teleport",
					Values = tbl4,
					Value = "None",
					Multi = false,
					AllowNone = true,
					Callback = fn18,
				})

				v32:Button({
					Title = "Reset Chest List",
					Callback = function()
						fn17()
					end,
				})

				v32:Button({
					Title = "Teleport To Chest",
					Callback = function()
						local character = game.Players.LocalPlayer.Character

						if character then
							if _G.ChestV then
								if character:FindFirstChild("HumanoidRootPart") then
									local v34 = tbl5[_G.ChestV]

									if v34 then
										local cFrame

										if v34.PrimaryPart then
											cFrame = v34.PrimaryPart.CFrame or v34:GetPivot()
										else
											cFrame = v34:GetPivot()
											character:PivotTo(cFrame)
											return
										end

										character:PivotTo(cFrame)
										return
									end

									return
								end

								return
							end

							return
						end
					end,
				})

				v32:Button({
					Title = "Open All Chests",
					Callback = function()
						local tbl6 = {}
						local v34, v35, v36 = pairs(workspace.Items:GetChildren())

						local i_1 = geniter({}, v34, v35, v36)

						for _, v37 in v34, v35, v36 do
							local exitTo = nil

							while true do
								if string.find(v37.Name, "Chest") then
									if v37.Name ~= "Stronghold Diamond Chest" then
										for _, descendant in pairs(v37:GetDescendants()) do
											if descendant:IsA("ProximityPrompt") then
												table.insert(tbl6, descendant)
											end
										end

										local v38 = table.pack(i_1())
										if v38[1] then
											v37 = v38[3]
											continue
										end
									else
										exitTo = 1
										break
									end
								else
									exitTo = 1
								end
								break
							end

							if exitTo == 1 then
								continue
							end
							break
						end

						local i_0
						i_1 = i_0

						local v37, v38, v39 = ipairs(tbl6)

						i_1 = geniter({}, v37, v38, v39)

						for _, v40 in v37, v38, v39 do
							if v40 then
								if v40:IsA("ProximityPrompt") then
									if v40.Enabled then
										pcall(function()
											v40.HoldDuration = 0
											fireproximityprompt(v40, 1)
											if typeof(chestLooted) ~= "function" then
												return
											end
											chestLooted()
										end)

										task.wait(0.05)
									end
								end
							end
						end
					end,
				})

				v32:Toggle({
					Title = "Auto Open All Chests",
					Default = false,
					Callback = function(autoOpenAllChests)
						_G.AutoOpenAllChests = autoOpenAllChests
						local i_0, F_0, s_0, m_0

						while _G.AutoOpenAllChests do
							local v34, v35, v36 = pairs(workspace.Items:GetChildren())

							local i_1 = geniter({}, v34, v35, v36)

							for _, v37 in v34, v35, v36 do
								local exitTo = nil

								while true do
									if string.find(v37.Name, "Chest") then
										if v37.Name ~= "Stronghold Diamond Chest" then
											for _, descendant in pairs(v37:GetDescendants()) do
												if descendant:IsA("ProximityPrompt") then
													if descendant.Enabled then
														pcall(function()
															descendant.HoldDuration = 0
															fireproximityprompt(descendant, 1)
															if typeof(chestLooted) ~= "function" then
																return
															end
															chestLooted()
														end)

														task.wait(0.05)
													end
												end
											end

											local v38 = table.pack(i_1())
											if v38[1] then
												v37 = v38[3]
												continue
											end
										else
											exitTo = 1
											break
										end
									else
										exitTo = 1
									end
									break
								end

								if exitTo == 1 then
									continue
								end
								break
							end

							i_1 = i_0

							task.wait(3)
						end
					end,
				})
			end

			v4:Space()

			getgenv().TypeSelect = {
				Resources = {
					"Log",
					"Chair",
					"Sapling",
					"Diamond",
					"Cultist",
					"Crossbow Cultist",
					"Alien",
					"Hologram Emitter",
				},
				Food = {
					"Morsel",
					"Cooked Morsel",
					"Steak",
					"Cooked Steak",
					"Berry",
					"Carrot",
					"Cake",
					"Chilli",
					"Stew",
					"Meat? Sandwich",
					"Corn",
					"Pumpkin",
				},
				Fuel = { "Coal", "Oil Barrel", "Fuel Canister", "Biofuel" },
				Metal = {
					"Broken Fan",
					"Sheet Metal",
					"Bolt",
					"Metal Chair",
					"Broken Microwave",
					"Old Car Engine",
					"Old Radio",
					"WashingMachine",
					"Cultist Gem",
					"Tyre",
					"Gem of the Forest Fragment",
					"UFO Junk",
					"UFO Component",
				},
				Tool = {
					"Old Flashlight",
					"Strong Flashlight",
					"Good Axe",
					"Strong Axe",
					"Chainsaw",
					"Good Sack",
					"Giant Sack",
					"Kunai",
					"Morningstar",
					"Wildfire",
					"Infernal Sack",
					"Defense Blueprint",
					"Bear Trap Blueprint",
					"Lava Mine Blueprint",
					"MedKit",
					"Bandage",
					"Spear",
					"Poison Spear",
					"Thorn Body",
					"Obsidiron Body",
					"Obsidiron Hammer",
					"Obsidiron Boots",
					"Cultist King Mace",
				},
				Gun = {
					"Revolver",
					"Revolver Ammo",
					"Rifle",
					"Rifle Ammo",
					"Tactical Shotgun",
					"Raygun",
					"Laser Canon",
					"Crossbow",
					"Infernal Crossbow",
					"Leather Body",
					"Iron Body",
					"Alien Amour",
				},
				Other = {
					"Halloween Candle",
					"Meteor Shard",
					"Gold Shard",
					"Raw Obsidiron Ore",
					"Scalding Obsidiron Ingot",
					"Obsidiron Ingot",
					"Anvil Front",
					"Anvil Base",
					"Anvil Back",
					"Sacrifice Totem",
					"Bunny Foot",
					"Wolf Pelt",
					"Alpha Wolf Pelt",
					"Bear Pelt",
					"Wolf Corpse",
					"Alpha Wolf Corpse",
					"Bear Corpse",
					"Polar Bear Pelt",
					"Coin Stack",
					"Arctic Wolf Pelt",
					"Mammoth Tusk",
					"Cultist King Antler",
					"Scorpion Shell",
				},
			}

			local tbl4
			tbl4 = { "Fuel", "Resources", "Metal", "Food", "Tool", "Gun", "Other" }
			local n13, tbl5, tbl6, fn16

			do
				local tbl7 = {}
				local v32, v33, v34 = ipairs(tbl4)

				i_1 = geniter({}, v32, v33, v34)

				for _, v35 in v32, v33, v34 do
					for _, v36 in ipairs(getgenv().TypeSelect[v35]) do
						tbl7[v36] = v35
					end
				end

				local tbl8 = {
					"morsel",
					"steak",
					"ribs",
					"cake",
					"apple",
					"stew",
					"sandwich",
					"corn",
					"carrot",
					"lollypop",
					"chowder",
					"pumpkin",
					"jelly",
					"dinner",
					"berry",
					"chilli",
					"stuffing",
					"turkey",
					"potato",
					"casserole",
					"pepper",
					"juice",
					"strawberry",
					"meat",
					"eel",
					"lionfish",
					"shark",
					"swordfish",
					"salmon",
					"mackerel",
					"clownfish",
					"char",
					"candy",
					"chocolate",
					"fish",
					"honeycomb",
					"egg",
					"mre",
					"fruit",
					"drink",
					"soup",
					"pie",
					"burger",
					"snack",
				}

				local tbl9 = {
					"gun",
					"revolver",
					"rifle",
					"shotgun",
					"cannon",
					"raygun",
					"crossbow",
					"ammo",
					"blowpipe",
					"flamethrower",
					"pelter",
					"dissolve ray",
					"blaster",
					"laser",
					"bow",
					"pistol",
					"launcher",
				}

				local tbl10 = {
					"axe",
					"sack",
					"flashlight",
					"spear",
					"sword",
					"shield",
					"katana",
					"kunai",
					"morningstar",
					"hammer",
					"staff",
					"dagger",
					"mace",
					"scythe",
					"trident",
					"trap",
					"flute",
					"rod",
					"helmet",
					"medkit",
					"meds kit",
					"bandage",
					"blueprint",
					"tablet",
					"recipe",
					"paint",
					"watering can",
					"boots",
					"armour",
					"armor",
					"body",
					"cloak",
					"shuriken",
					"shovel",
					"skates",
					"spanner",
					"grenade",
					"dynamite",
					"scanner",
					"claws",
					"pickaxe",
					"sickle",
					"vest",
					"key",
					"tool",
					"kit",
					"pack",
					"pouch",
				}

				local tbl11 = {
					"metal",
					"microwave",
					"washing machine",
					"washingmachine",
					"tyre",
					"radio",
					"car engine",
					"gears",
					"ufo component",
					"ufo junk",
					"ufo scrap",
					"broken fan",
					"super bolt",
					"bolt",
					"iron",
					"steel",
					"copper",
					"bronze",
					"scrap",
					"part",
					"wire",
					"circuit",
					"chip",
				}

				local tbl12 = {
					"log",
					"plank",
					"sapling",
					"pelt",
					"diamond",
					"feather",
					"shell",
					"antler",
					"tusk",
					"gem",
					"shard",
					"ore",
					"ingot",
					"fur tuft",
					"flower",
					"petal",
					"bulb",
					"mandrake",
					"dripleaf",
					"vine",
					"acorn",
					"seed",
					"wood",
					"stone",
					"rock",
					"crystal",
					"leather",
					"bone",
					"fossil",
					"relic",
					"artifact",
					"totem",
					"fragment",
					"essence",
				}

				local function fn17(arg, arg2)
					for _, v35 in ipairs(arg2) do
						if string.find(arg, v35, 1, true) then
							return true
						end
					end

					return false
				end

				local tbl13 = {}

				local function fn18(arg, arg2)
					local v35 = arg
					local v36 = arg2
					if tbl7[v35] then
						return tbl7[v35]
					end

					if tbl13[v35] then
						return tbl13[v35]
					end
					local str, v37, n16

					if v36 then
						str = nil

						if v36:GetAttribute("RestoreHunger") ~= nil then
							str = "Food"
						elseif v36:GetAttribute("AmmoType") ~= nil or v36:GetAttribute("ProjectileDamage") ~= nil then
							str = "Gun"
						end

						local v38 = tostring
						local attribute = v36:GetAttribute("ToolName")

						local v39 = v38(attribute or "")

						if not str then
							if v39 ~= "Firearm" then
								if v36:GetAttribute("Interaction") ~= "Tool" then
									if v39 ~= "" then
										str = "Tool"
									elseif v36:GetAttribute("FuelValue") ~= nil then
										str = "Fuel"
									end
								else
									str = "Tool"
								end
							else
								str = "Gun"
							end
						end

						if not str then
							v37 = string.lower(v35)

							if fn17(v37, tbl8) then
								str = "Food"
							elseif v37 ~= "coal" then
								if v37 ~= "biofuel" and not (string.find(v37, "fuel", 1, true) or string.find(v37, "oil barrel", 1, true)) then
									if fn17(v37, tbl9) then
										str = "Gun"
									elseif fn17(v37, tbl10) then
										str = "Tool"
									elseif fn17(v37, tbl11) then
										str = "Metal"
									elseif fn17(v37, tbl12) then
										str = "Resources"
									else
										str = "Other"
									end
								else
									str = "Fuel"
								end
							else
								str = "Fuel"
							end
						end
					else
						v37 = string.lower(v35)

						if fn17(v37, tbl8) then
							str = "Food"
						elseif v37 ~= "coal" then
							if v37 ~= "biofuel" and not (string.find(v37, "fuel", 1, true) or string.find(v37, "oil barrel", 1, true)) then
								if fn17(v37, tbl9) then
									str = "Gun"
								elseif fn17(v37, tbl10) then
									str = "Tool"
								elseif fn17(v37, tbl11) then
									str = "Metal"
								elseif fn17(v37, tbl12) then
									str = "Resources"
								else
									str = "Other"
								end
							else
								str = "Fuel"
							end
						else
							str = "Fuel"
						end
					end

					tbl13[v35] = str
					return str
				end

				local tbl14 = {}
				local v35, v36, v37 = ipairs(tbl4)

				i_1 = geniter({}, v35, v36, v37)

				for _, v38 in v35, v36, v37 do
					tbl14[v38] = {}

					for _, v39 in ipairs(getgenv().TypeSelect[v38]) do
						table.insert(tbl14[v38], v39)
					end
				end

				local tbl15 = {}
				local tbl16 = {}
				tbl5 = {}
				tbl6 = {}
				local tbl17 = {}

				local function fn19()
					table.clear(tbl17)
					local v38, v39, v40 = ipairs(tbl4)

					local i_1 = geniter({}, v38, v39, v40)

					for _, v41 in v38, v39, v40 do
						tbl15[v41] = {}
						tbl16[v41] = false
						local v42 = tbl6
						v42[v41] = v42[v41] or {}
						local v43 = ipairs
						local tbl18 = tbl14[v41] or {}

						for _, v44 in v43(tbl18) do
							tbl15[v41][v44] = true
							tbl17[v44] = true
						end
					end
				end

				fn19()

				fn16 = function(arg, arg2)
					if type(arg) == "string" and arg ~= "" then
						if not tbl17[arg] then
							local v38 = string
							if not v38.find(v38.lower(arg), "chest", 1, true) then
								local v39 = fn18(arg, arg2)
								tbl15[v39][arg] = true
								tbl17[arg] = true
								tbl16[v39] = true
								return true
							end
						end
					end

					return false
				end

				local function fn20(arg)
					local tbl18 = {}
					local tbl19 = {}

					for k in pairs(tbl15[arg]) do
						local v38 = string

						if v38.find(v38.lower(k), "chest", 1, true) then
							tbl15[arg][k] = nil
						else
							table.insert(tbl18, k)
							tbl19[k] = string.lower(k)
						end
					end

					table.sort(tbl18, function(arg2, arg3)
						return tbl19[arg2] < tbl19[arg3]
					end)

					getgenv().TypeSelect[arg] = tbl18
					tbl16[arg] = false
					return tbl18
				end

				local function fn21()
					for _, v38 in ipairs(tbl4) do
						fn20(v38)
					end
				end

				local flag5 = false
				local v38 = flag5

				local function fn22(arg2)
					if flag5 then
						if type(arg2) == "function" then
							task.spawn(function()
								while flag5 do
									task.wait(0.1)
								end

								arg2()
							end)
						end

						return
					end

					flag5 = true

					task.spawn(function()
						pcall(function()
							local children = items3:GetChildren()

							for i, child in ipairs(children) do
								fn16(child.Name, child)

								if i % 100 == 0 then
									RunService.Heartbeat:Wait()
								end
							end

							if v38 then
								local foryxeAdminV3 = v30:FindFirstChild("ForyxeAdmin_V3")

								if foryxeAdminV3 then
									foryxeAdminV3 = foryxeAdminV3:FindFirstChild("EnumHandler")

									if foryxeAdminV3 then
										foryxeAdminV3 = foryxeAdminV3:FindFirstChild("Enums")

										if foryxeAdminV3 then
											foryxeAdminV3 = foryxeAdminV3:FindFirstChild("itemnames")
											foryxeAdminV3 = foryxeAdminV3 and foryxeAdminV3:GetAttribute("EnumValues")
										end
									end
								end

								if type(foryxeAdminV3) == "string" then
									local v39 = string.split(foryxeAdminV3, "\\")

									for i, v40 in ipairs(v39) do
										fn16(v40)

										if i % 100 == 0 then
											RunService.Heartbeat:Wait()
										end
									end
								end
							end

							for _, v39 in ipairs(tbl4) do
								if tbl16[v39] then
									local v40 = fn20(v39)
									local v41 = tbl5[v39]

									if v41 then
										RunService.Heartbeat:Wait()
										v41:Refresh(v40)
										v41:Select(tbl6[v39] or {})
									end
								end
							end
						end)

						flag5 = false
						if type(arg2) ~= "function" then
							return
						end
						task.wait(0.1)
						arg2()
					end)
				end

				fn21()

				RunService.Heartbeat:Wait()
				v5:Space()
				_G.ItemToPos = "Player"

				local v39 = v5:Section({
					Title = "Bring Settings",
					ConfigFlagKey = "Settings",
					Icon = "settings",
					Box = true,
					BoxBorder = true,
					Opened = true,
				})

				v39:Dropdown({
					Title = "Drop Item To",
					Values = { "Player", "Campfire", "Scrapper" },
					Value = "Player",
					Callback = function(itemToPos)
						_G.ItemToPos = itemToPos
					end,
				})

				_G.BringWithoutTPMode = "Normal"

				v39:Dropdown({
					Title = "Bring Mode",
					Values = { "Normal", "Fast" },
					Value = "Normal",
					Callback = function(bringWithoutTPMode)
						_G.BringWithoutTPMode = bringWithoutTPMode
					end,
				})

				v39:Toggle({
					Title = "Admin Only Items",
					Desc = "Include items from admin folder in database",
					Value = false,
					Type = "Checkbox",
					Callback = function(arg)
						if arg ~= v38 then
							v38 = arg
							fn22()
							return
						end
					end,
				})

				v39:Button({
					Title = "Refresh Item Database",
					Icon = "refresh-cw",
					Callback = function()
						fn22()

						lib:Notify({
							Title = "Bring database refreshed",
							Content = "Loaded the complete replicated item catalog.",
							Duration = 3,
						})
					end,
				})

				v5:Space()

				local tbl18 = {
					Fuel = "flame",
					Resources = "logs",
					Metal = "wrench",
					Food = "beef",
					Tool = "hammer",
					Gun = "crosshair",
					Other = "package",
				}

				local v40, v41, v42 = ipairs(tbl4)

				i_1 = geniter({}, v40, v41, v42)

				for k, v43 in v40, v41, v42 do
					local v44 = getgenv().TypeSelect[v43]
					v5:Space()

					local v45 = v5:Section({
						Title = v43,
						ConfigFlagKey = v43 .. " Section",
						Icon = tbl18[v43] or "box",
						Box = true,
						BoxBorder = true,
						Opened = true,
					})

					local tbl19 = {}

					tbl5[v43] = v45:Dropdown({
						Title = "Select " .. v43,
						Values = v44,
						Value = {},
						Multi = true,
						AllowNone = true,
						Callback = function(arg)
							tbl19 = arg
							tbl6[v43] = arg
						end,
					})

					v45:Button({
						Title = "Bring " .. v43,
						Desc = "Bring selected " .. v43 .. " items",
						Callback = function()
							if _G.BringWithoutTPMode ~= "Fast" then
								fn13(tbl19)
								return
							end
							fn12(tbl19)
						end,
					})

					if k % 2 == 0 then
						RunService.Heartbeat:Wait()
					end
				end
			end

			do
				local function fn17()
					pcall(function()
						lib:Notify({
							Title = "Xander | Getting Item Data...",
							Content = "Script is getting item data in background...",
							Duration = 3,
							Icon = "database",
						})
					end)

					task.wait(1.5)

					pcall(function()
						lib:Notify({
							Title = "Xander | Item Data Loaded",
							Content = "Bring item database is ready to use.",
							Duration = 3,
							Icon = "check-circle",
						})
					end)
				end

				task.spawn(fn17)
			end

			if getgenv().__FN99BringItemConnection then
				pcall(function()
					getgenv().__FN99BringItemConnection:Disconnect()
				end)
			end

			do
				local childAdded = items3.ChildAdded

				getgenv().__FN99BringItemConnection = childAdded:Connect(function(arg)
					fn16(arg.Name, arg)
				end)
			end

			RunService.Heartbeat:Wait()

			do
				local v32 = v6:Section({
					Title = "Locations",
					ConfigFlagKey = "Teleport",
					Icon = "map-pin",
					Box = true,
					BoxBorder = true,
					Opened = true,
				})

				local function fn17()
					local localPlayer3 = game:GetService("Players").LocalPlayer

					if localPlayer3 then
						if localPlayer3.Character then
							if localPlayer3.Character:FindFirstChild("HumanoidRootPart") then
								localPlayer3.Character:PivotTo(CFrame.new(0, 9, 0))
								return
							end
						end
					end
				end

				v32:Button({ Title = "Tp to Campfire", Locked = false, Callback = fn17 })

				v32:Button({
					Title = "Tp to Fish",
					Locked = false,
					Callback = function()
						local localPlayer3 = game.Players.LocalPlayer
						local humanoidRootPart = localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")
						local map = workspace:FindFirstChild("Map")

						if map then
							map = workspace.Map:FindFirstChild("Landmarks")

							if map then
								map = workspace.Map.Landmarks:FindFirstChild("Fishing Hut")

								if humanoidRootPart then
									if map then
										local cframe

										if map:GetPivot().Position then
											cframe = CFrame.new(map:GetPivot().Position) or map.CFrame
										else
											cframe = map.CFrame
											humanoidRootPart.CFrame = cframe
											return
										end

										humanoidRootPart.CFrame = cframe
										return
									end
								elseif map then
									return
								end
							end
						end

						fn4("No Fishing Hut", "Please expand map", "warning", 2)
					end,
				})

				v32:Button({
					Title = "Tp to Skills Building",
					Locked = false,
					Callback = function()
						local localPlayer3 = game.Players.LocalPlayer
						local humanoidRootPart = localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")
						local map = workspace:FindFirstChild("Map")

						if map then
							local landmarks = map:FindFirstChild("Landmarks")

							if landmarks then
								map = map.Landmarks:FindFirstChild("Skills Building")

								if humanoidRootPart then
									if map then
										local cFrame

										if map.PrimaryPart then
											cFrame = map.PrimaryPart.CFrame or map:GetPivot()
										else
											cFrame = map:GetPivot()
											humanoidRootPart.CFrame = cFrame
											return
										end

										humanoidRootPart.CFrame = cFrame
										return
									end
								end
							else
								map = landmarks
							end
						end

						fn4("No Skills Building", "Please expand map", "warning", 2)
					end,
				})

				v32:Button({
					Title = "Tp to Stronghold",
					Locked = false,
					Callback = function()
						local localPlayer3 = game.Players.LocalPlayer
						local humanoidRootPart = localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")
						local map = workspace:FindFirstChild("Map")

						if map then
							local landmarks = map:FindFirstChild("Landmarks")

							if landmarks then
								map = map.Landmarks:FindFirstChild("Stronghold")

								if humanoidRootPart then
									if map then
										local cFrame

										if map.PrimaryPart then
											cFrame = map.PrimaryPart.CFrame or map:GetPivot()
										else
											cFrame = map:GetPivot()
											humanoidRootPart.CFrame = cFrame
											return
										end

										humanoidRootPart.CFrame = cFrame
										return
									end
								end
							else
								map = landmarks
							end
						end

						fn4("No Stronghold", "Please expand map", "warning", 2)
					end,
				})

				v32:Button({
					Title = "Tp to ToolWorkshop",
					Locked = false,
					Callback = function()
						local localPlayer3 = game.Players.LocalPlayer
						local humanoidRootPart = localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")
						local map = workspace:FindFirstChild("Map")

						if map then
							local landmarks = map:FindFirstChild("Landmarks")

							if landmarks then
								map = map.Landmarks:FindFirstChild("ToolWorkshop")

								if humanoidRootPart then
									if map then
										local cFrame

										if map.PrimaryPart then
											cFrame = map.PrimaryPart.CFrame or map:GetPivot()
										else
											cFrame = map:GetPivot()
											humanoidRootPart.CFrame = cFrame
											return
										end

										humanoidRootPart.CFrame = cFrame
										return
									end
								end
							else
								map = landmarks
							end
						end

						fn4("No ToolWorkshop", "Please expand map", "warning", 2)
					end,
				})

				v32:Button({
					Title = "Tp to Sacrifice area",
					Locked = false,
					Callback = function()
						local localPlayer3 = game.Players.LocalPlayer
						local humanoidRootPart = localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")
						local map = workspace:FindFirstChild("Map")

						if map then
							local landmarks = map:FindFirstChild("Landmarks")

							if landmarks then
								local volcano = landmarks:FindFirstChild("Volcano")

								if volcano then
									local functional = volcano:FindFirstChild("Functional")

									if functional then
										local sacrifice = functional:FindFirstChild("Sacrifice")

										if sacrifice then
											if humanoidRootPart then
												if not sacrifice:IsA("BasePart") then
													local v33 = nil

													if sacrifice:IsA("Model") then
														local primaryPart = sacrifice.PrimaryPart

														if primaryPart then
															sacrifice = primaryPart
														else
															sacrifice = sacrifice:FindFirstChildWhichIsA("BasePart")
															if not sacrifice then
																fn4("No Sacrifice", "Cannot find part inside Sacrifice model", "warning", 2)
																return
															end
														end

														humanoidRootPart.CFrame = sacrifice.CFrame + Vector3.new(0, 5, 0)
														return
													else
														sacrifice = v33
													end

													fn4("No Sacrifice", "Cannot find part inside Sacrifice model", "warning", 2)
													return
												end

												humanoidRootPart.CFrame = sacrifice.CFrame + Vector3.new(0, 5, 0)
												return
											end

											return
										end

										return fn4("No Sacrifice", "Sacrifice not found", "warning", 2)
									end

									return fn4("No Sacrifice", "Functional not found", "warning", 2)
								end

								return fn4("No Sacrifice", "Volcano not found", "warning", 2)
							end

							return fn4("No Sacrifice", "Landmarks not found", "warning", 2)
						end

						return fn4("No Sacrifice", "Map not found", "warning", 2)
					end,
				})

				v32:Button({
					Title = "Tp to Ice Temple",
					Locked = false,
					Callback = function()
						local localPlayer3 = game.Players.LocalPlayer
						local humanoidRootPart = localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")
						local map = workspace:FindFirstChild("Map")

						if map then
							local landmarks = map:FindFirstChild("Landmarks")

							if landmarks then
								map = map.Landmarks:FindFirstChild("Ice Temple")

								if humanoidRootPart then
									if map then
										local cFrame

										if map.PrimaryPart then
											cFrame = map.PrimaryPart.CFrame or map:GetPivot()
										else
											cFrame = map:GetPivot()
											humanoidRootPart.CFrame = cFrame
											return
										end

										humanoidRootPart.CFrame = cFrame
										return
									end
								end
							else
								map = landmarks
							end
						end

						fn4("No Ice Temple", "Please expand map", "warning", 2)
					end,
				})

				v32:Button({
					Title = "Tp to Snow Clothing Shop",
					Locked = false,
					Callback = function()
						local localPlayer3 = game.Players.LocalPlayer
						local humanoidRootPart = localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")
						local map = workspace:FindFirstChild("Map")

						if map then
							local landmarks = map:FindFirstChild("Landmarks")

							if landmarks then
								map = map.Landmarks:FindFirstChild("Snow Clothing Shop")

								if humanoidRootPart then
									if map then
										local cFrame

										if map.PrimaryPart then
											cFrame = map.PrimaryPart.CFrame or map:GetPivot()
										else
											cFrame = map:GetPivot()
											humanoidRootPart.CFrame = cFrame
											return
										end

										humanoidRootPart.CFrame = cFrame
										return
									end
								end
							else
								map = landmarks
							end
						end

						fn4("No Snow Clothing Shop", "Please expand map", "warning", 2)
					end,
				})

				v32:Button({
					Title = "Tp to Research Facility",
					Locked = false,
					Callback = function()
						local localPlayer3 = game.Players.LocalPlayer
						local humanoidRootPart = localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")
						local map = workspace:FindFirstChild("Map")

						if map then
							local landmarks = map:FindFirstChild("Landmarks")

							if landmarks then
								map = map.Landmarks:FindFirstChild("Research Facility")

								if humanoidRootPart then
									if map then
										local cFrame

										if map.PrimaryPart then
											cFrame = map.PrimaryPart.CFrame or map:GetPivot()
										else
											cFrame = map:GetPivot()
											humanoidRootPart.CFrame = cFrame
											return
										end

										humanoidRootPart.CFrame = cFrame
										return
									end
								end
							else
								map = landmarks
							end
						end

						fn4("No Research Facility", "Please expand map", "warning", 2)
					end,
				})

				local function fn18()
					local localPlayer3 = game.Players.LocalPlayer
					local character = localPlayer3.Character

					if character then
						character = localPlayer3.Character:FindFirstChild("HumanoidRootPart")
					end

					local map = workspace:FindFirstChild("Map")

					if map then
						local landmarks = map:FindFirstChild("Landmarks")

						if landmarks then
							map = map.Landmarks:FindFirstChild("Research Outpost")

							if character then
								if map then
									local cFrame

									if map.PrimaryPart then
										cFrame = map.PrimaryPart.CFrame or map:GetPivot()
									else
										cFrame = map:GetPivot()
										character.CFrame = cFrame
										return
									end

									character.CFrame = cFrame
									return
								end
							end
						else
							map = landmarks
						end
					end

					fn4("No Research Outpost", "Please expand map", "warning", 2)
				end

				v32:Button({ Title = "Tp to Research Outpost", Locked = false, Callback = fn18 })
			end

			v6:Space()

			do
				local v32 = v6:Section({
					Title = "Player Teleport",
					ConfigFlagKey = "Player",
					Icon = "users",
					Box = true,
					BoxBorder = true,
					Opened = true,
				})

				local tbl7 = {}
				local v33 = nil

				local function fn17()
					tbl7 = {}
					local v34 = ipairs
					local Players2 = game:GetService("Players")

					for _, player_ in v34(Players2:GetPlayers()) do
						table.insert(tbl7, player_.Name)
					end

					if v33 then
						v33:Refresh(tbl7)
						return
					end
				end

				fn17()
				game:GetService("Players").PlayerAdded:Connect(fn17)
				game:GetService("Players").PlayerRemoving:Connect(fn17)

				v33 = v32:Dropdown({
					Title = "Select Player",
					Values = tbl7,
					Value = "None",
					Callback = function(selectedTpPlayer)
						_G.SelectedTpPlayer = selectedTpPlayer
					end,
				})

				v32:Button({
					Title = "Tp to Selected Player",
					Callback = function()
						local localPlayer3 = game:GetService("Players").LocalPlayer
						local humanoidRootPart = localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")
						local selectedTpPlayer = _G.SelectedTpPlayer

						if selectedTpPlayer then
							selectedTpPlayer = game:GetService("Players"):FindFirstChild(_G.SelectedTpPlayer)

							if selectedTpPlayer then
								local character = selectedTpPlayer.Character

								if character then
									selectedTpPlayer = selectedTpPlayer.Character:FindFirstChild("HumanoidRootPart")

									if humanoidRootPart then
										if selectedTpPlayer then
											humanoidRootPart.CFrame = selectedTpPlayer.CFrame + Vector3.new(0, 3, 0)
											return
										end
									end
								else
									selectedTpPlayer = character
								end
							end
						end

						fn4("Teleport", "Invalid player or no character", "warning", 2)
					end,
				})
			end

			do
				local v32 = v6:Section({
					Title = "NPC Teleport",
					ConfigFlagKey = "NPC",
					Icon = "bot",
					Box = true,
					BoxBorder = true,
					Opened = true,
				})

				local tbl7 = {}
				local v33 = nil

				local function fn17()
					tbl7 = {}
					local characters2 = workspace:FindFirstChild("Characters")

					if characters2 then
						for _, child in ipairs(characters2:GetChildren()) do
							if child:IsA("Model") then
								if not table.find(tbl7, child.Name) then
									table.insert(tbl7, child.Name)
								end
							end
						end
					end

					table.sort(tbl7)
					if #tbl7 ~= 0 then
						return
					end
					table.insert(tbl7, "None")
				end

				local function fn18()
					fn17()
					if v33 then
						v33:Refresh(tbl7)
						return
					end
				end

				fn17()

				v33 = v32:Dropdown({
					Title = "Select NPC",
					Values = tbl7,
					Value = "None",
					Callback = function(selectedTpNpc)
						_G.SelectedTpNpc = selectedTpNpc
					end,
				})

				v32:Button({
					Title = "Tp to NPC",
					Callback = function()
						local selectedTpNpc = _G.SelectedTpNpc

						if selectedTpNpc then
							if not (selectedTpNpc == "None") then
								local characters2 = workspace:FindFirstChild("Characters")

								if characters2 then
									characters2 = characters2:FindFirstChild(selectedTpNpc)

									if characters2 then
										local humanoidRootPart = characters2:FindFirstChild("HumanoidRootPart")

										if humanoidRootPart then
											characters2 = humanoidRootPart
										else
											characters2 = characters2.PrimaryPart or characters2:FindFirstChildWhichIsA("BasePart")
										end
									end
								end

								if game.Players.LocalPlayer.Character then
									local humanoidRootPart = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

									if humanoidRootPart then
										if characters2 then
											humanoidRootPart.CFrame = characters2.CFrame
											fn4("Tp to NPC", "Teleported to " .. selectedTpNpc, "info", 2)
											return
										end
									end
								end

								fn4("Tp to NPC", "Target NPC or part not found", "warning", 2)
								return
							end
						end

						return fn4("Tp to NPC", "No NPC selected", "warning", 2)
					end,
				})

				local function fn19()
					fn18()
					fn4("Tp to NPC", "NPC list refreshed", "info", 1.5)
				end

				v32:Button({ Title = "Refresh NPC List", Callback = fn19 })
			end

			local fn17

			fn17 = function()
				if _G.TreePreviewParts then
					for _, treePreviewPart in ipairs(_G.TreePreviewParts) do
						treePreviewPart:Destroy()
					end
				end

				_G.TreePreviewParts = {}
			end

			local fn18

			local function fn19(arg)
				fn17()

				if _G.ShowcasePlant then
					for _, v32 in ipairs(arg) do
						local part = Instance.new("Part")
						part.Size = Vector3.new(0.5, 0.5, 0.5)
						local v33 = Enum
						part.Shape = v33.PartType.Ball
						part.Material = v33.Material.Neon
						part.Color = Color3.new(0, 1, 0.47058824)
						part.Anchored = true
						part.CanCollide = false
						part.Position = Vector3.new(v32.X, _G.ShapeHeight or 0, v32.Z)
						part.Parent = v23
						table.insert(_G.TreePreviewParts, part)
					end

					return
				end
			end

			fn18 = function()
				if _G.ShowcasePlant then
					local shape = _G.Shape
					local v32 = getgenv().TreeShapes[shape]

					if v32 then
						local position

						if _G.PositionsChosenShape == "Player" then
							local character = localPlayer.Character

							if character and character:FindFirstChild("HumanoidRootPart") then
								position = character.HumanoidRootPart.Position
							else
								position = Vector3.zero
							end
						elseif _G.PositionsChosenShape ~= "Last Planted" then
							local mainFire = v23:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire")
							position = mainFire:GetPivot().Position
						elseif _G.LastPlantPos then
							position = _G.LastPlantPos
						else
							position = v23:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPivot().Position
						end

						local v33 = v32(position, _G.ShapeRadius or 20, _G.ShapeSpacing or 1)
						fn19(v33)
						return
					end

					return
				end
			end

			do
				local function fn20(arg, arg2, arg3)
					local tbl7 = {}
					local num = tonumber(arg2)
					local num2 = tonumber(arg3)

					for i = -num, num, num2 do
						tbl7[#tbl7 + 1] = Vector3.new(arg.X + i, 0, arg.Z)
						tbl7[#tbl7 + 1] = Vector3.new(arg.X, 0, arg.Z + i)
					end

					return tbl7
				end

				getgenv().TreeShapes = {
					Square = function(arg, arg2, arg3)
						local tbl7 = {}
						local num = tonumber(arg2)
						local num2 = tonumber(arg3)

						for i = -num, num, num2 do
							tbl7[#tbl7 + 1] = Vector3.new(arg.X + i, 0, arg.Z - num)
							tbl7[#tbl7 + 1] = Vector3.new(arg.X + i, 0, arg.Z + num)
						end

						for i = -num + num2, num - num2, num2 do
							tbl7[#tbl7 + 1] = Vector3.new(arg.X - num, 0, arg.Z + i)
							tbl7[#tbl7 + 1] = Vector3.new(arg.X + num, 0, arg.Z + i)
						end

						return tbl7
					end,
					Circle = function(arg, arg2, arg3)
						local tbl7 = {}
						local num = tonumber(arg2)
						local n16 = math.floor(6.2831853071795862 * num / tonumber(arg3))
						local n17 = 6.2831853071795862 / n16
						local s_1 = 1
						local F_1 = n16 - 1 + 0
						local i_1 = 0 - s_1
						i_1 += s_1

						if i_1 <= F_1 then
							local v32 = i_1

							while true do
								local n18 = n17 * v32
								local n19 = #tbl7 + 1
								local z = arg.Z
								tbl7[n19] = Vector3.new(arg.X + num * math.cos(n18), 0, z + num * math.sin(n18))
								i_1 += s_1

								if i_1 <= F_1 then
									v32 = i_1
								else
									break
								end
							end
						end

						return tbl7
					end,
					Spiral = function(arg, arg2, arg3)
						local tbl7 = {}
						local num = tonumber(arg2)
						local num2 = tonumber(arg3)
						local n16 = 0
						local n17 = 0

						if n16 < num then
							repeat
								local n18 = #tbl7 + 1
								local z = arg.Z
								tbl7[n18] = Vector3.new(arg.X + n16 * math.cos(n17), 0, z + n16 * math.sin(n17))
								n17 += 0.2
								n16 += num2 / 2 * 3.1415926535897931
							until not (n16 < num)
						end

						return tbl7
					end,
					Triangle = function(arg, arg2, arg3)
						local tbl7 = {}
						local num = tonumber(arg2)
						local num2 = tonumber(arg3)

						for i = -num, num, num2 do
							tbl7[#tbl7 + 1] = Vector3.new(arg.X + i, 0, arg.Z + num)
						end

						for i = 0, num, num2 do
							tbl7[#tbl7 + 1] = Vector3.new(arg.X - num + i, 0, arg.Z + num - i)
							tbl7[#tbl7 + 1] = Vector3.new(arg.X + num - i, 0, arg.Z + num - i)
						end

						return tbl7
					end,
					Diamond = function(arg, arg2, arg3)
						local tbl7 = {}
						local num = tonumber(arg2)
						local num2 = tonumber(arg3)

						for i = -num, num, num2 do
							local n16 = num - math.abs(i)
							tbl7[#tbl7 + 1] = Vector3.new(arg.X + i, 0, arg.Z + n16)
							tbl7[#tbl7 + 1] = Vector3.new(arg.X + i, 0, arg.Z - n16)
						end

						return tbl7
					end,
					Heart = function(arg, arg2, arg3)
						local tbl7 = {}
						local num = tonumber(arg2)
						local n16 = tonumber(arg3) / 20

						for i = 0, 3.1415926535897931, n16 do
							local n17 = #tbl7 + 1
							local z = arg.Z
							tbl7[n17] = Vector3.new(arg.X + num * 16 * math.sin(i) ^ 3 * 0.1, 0, z + num * (13 * math.cos(i) - 5 * math.cos(2 * i) - 2 * math.cos(3 * i) - math.cos(4 * i)) * 0.1)
						end

						return tbl7
					end,
					Cross = fn20,
					Star = function(arg, arg2, arg3)
						local tbl7 = {}
						local num = tonumber(arg2)
						tonumber(arg3)
						local s_1 = 1
						local F_1 = 9
						local i_1 = 0 - s_1
						i_1 += s_1
						local v32 = i_1

						while true do
							local n16

							if v32 % 2 == 0 then
								n16 = num or num * 0.5
							else
								n16 = num * 0.5
							end

							local n17 = 0.62831853071795862 * v32
							local n18 = #tbl7 + 1
							local z = arg.Z
							tbl7[n18] = Vector3.new(arg.X + n16 * math.cos(n17), 0, z + n16 * math.sin(n17))
							i_1 += s_1
							if i_1 <= F_1 then
								v32 = i_1
								continue
							end
							break
						end

						return tbl7
					end,
					Pentagon = function(arg, arg2, arg3)
						local tbl7 = {}
						local num = tonumber(arg2)
						tonumber(arg3)
						local s_1 = 1
						local F_1 = 4
						local i_1 = 0 - s_1
						i_1 += s_1
						local v32 = i_1

						while true do
							local n16 = v32 * 1.2566370614359172
							local n17 = #tbl7 + 1
							local z = arg.Z
							tbl7[n17] = Vector3.new(arg.X + num * math.cos(n16), 0, z + num * math.sin(n16))
							i_1 += s_1

							if i_1 <= F_1 then
								v32 = i_1
							else
								break
							end
						end

						return tbl7
					end,
				}
			end

			do
				local flag5 = true
				local tbl7 = {}
				local tbl8 = {}

				local function createBillboardGui()
					local assets = ReplicatedStorage2:FindFirstChild("Assets")

					if assets then
						assets = assets:FindFirstChild("Interface")

						if assets then
							assets = assets:FindFirstChild("HealthBars")

							if assets then
								assets = assets:FindFirstChild("HealthBar")
								if assets then
									return assets:Clone()
								end
							end
						end
					end

					local billboardGui = Instance.new("BillboardGui")
					billboardGui.Name = "HealthBar"
					billboardGui.Size = UDim2.new(4, 0, 0.8, 0)
					billboardGui.AlwaysOnTop = true

					billboardGui.MaxDistance = 300
					billboardGui.LightInfluence = 0
					local imageButton = Instance.new("ImageButton")
					imageButton.Name = "HealthBar"
					imageButton.Size = UDim2.new(0.8, 0, 0.5, 0)
					imageButton.Position = UDim2.new(0.5, 0, 0.5, 0)
					imageButton.AnchorPoint = Vector2.new(0.5, 0.5)
					imageButton.BackgroundColor3 = Color3.new(0.16862746, 0.16862746, 0.16862746)
					imageButton.BorderSizePixel = 0
					imageButton.Parent = billboardGui
					local uiStroke = Instance.new("UIStroke")
					uiStroke.Color = Color3.new(0.078431375, 0.078431375, 0.078431375)
					uiStroke.Thickness = 1
					uiStroke.Parent = imageButton
					local imageButton2 = Instance.new("ImageButton")
					imageButton2.Name = "Bar"
					imageButton2.Size = UDim2.new(1, 0, 1, 0)
					imageButton2.Position = UDim2.new(0, 0, 0.5, 0)
					imageButton2.AnchorPoint = Vector2.new(0, 0.5)
					imageButton2.BackgroundColor3 = Color3.new(0, 0.6666667, 0)
					imageButton2.BorderSizePixel = 0
					imageButton2.Parent = imageButton
					local s_1 = 1
					local F_1 = 4
					local i_1 = 1 - s_1
					i_1 += s_1
					local v32 = i_1

					while true do
						local frame = Instance.new("Frame")
						frame.Name = "HealthLine"
						frame.Size = UDim2.new(0, 1, 1, 0)
						frame.Position = UDim2.new(v32 * 0.2, 0, 0.5, 0)
						frame.AnchorPoint = Vector2.new(0.5, 0.5)
						frame.BackgroundColor3 = Color3.new(0.16862746, 0.16862746, 0.16862746)
						frame.BorderSizePixel = 0
						frame.ZIndex = 2
						frame.Parent = imageButton
						i_1 += s_1

						if i_1 <= F_1 then
							v32 = i_1
						else
							break
						end
					end

					return billboardGui
				end

				local function fn20(arg, arg2)
					local v32 = arg
					local v33 = arg2

					if v32 then
						if v32.Parent then
							if v33 then
								if v33.Parent then
									local attribute = v32:GetAttribute("Health")

									if attribute then
										local attribute2 = v32:GetAttribute("MaxHealth")

										if attribute2 then
											if attribute2 <= 0 then
												v32:SetAttribute("_XanderMaxHealth", attribute)
												attribute2 = attribute
											end
										else
											attribute2 = v32:GetAttribute("_XanderMaxHealth")

											if not attribute2 or attribute2 <= 0 then
												v32:SetAttribute("_XanderMaxHealth", attribute)
												attribute2 = attribute
											end
										end

										local hitRegisters = v32:FindFirstChild("HitRegisters")

										if hitRegisters then
											local n17 = 0

											for k, v34 in pairs(hitRegisters:GetAttributes()) do
												if type(v34) == "number" then
													if k:sub(1, 6) == "Local_" or k:find("Damage") then
														n17 += v34
													end
												end
											end

											attribute = math.max(0, attribute - n17)
										end

										local n17

										if attribute2 > 0 then
											n17 = math.clamp(attribute / attribute2, 0, 1)
										else
											n17 = 0
										end

										local healthBar = v33:FindFirstChild("HealthBar")

										if healthBar then
											local bar = healthBar:FindFirstChild("Bar")

											if bar then
												bar.Size = UDim2.new(n17, 0, 1, 0)

												if n17 <= 0.25 then
													bar.BackgroundColor3 = Color3.new(1, 0, 0)
												else
													bar.BackgroundColor3 = Color3.new(0, 0.6666667, 0)
												end
											end
										end
										if attribute < attribute2 then
											if attribute > 0 then
												v33.Enabled = true
												return
											end
											v33.Enabled = false
											return
										end

										v33.Enabled = false
										return
									end

									v33.Enabled = false
									return
								end

								return
							end

							return
						end

						return
					end
				end

				local function fn21(arg)
					local v32 = arg

					if v32 then
						if v32:IsA("Model") then
							if v32:GetAttribute("Resource") ~= "Tree" then
								local v33 = string
								if not v33.find(v33.lower(v32.Name), "tree", 1, true) then
									return
								end
							end

							local trunk = v32:FindFirstChild("Trunk")

							if trunk then
								if not trunk:IsA("BasePart") then
									trunk = trunk:FindFirstChildWhichIsA("BasePart")

									if not trunk then
										trunk = v32.PrimaryPart

										if not trunk then
											trunk = v32:FindFirstChildWhichIsA("BasePart")
											if not trunk then
												return
											end
										end
									end
								end
							else
								trunk = v32.PrimaryPart

								if not trunk then
									trunk = v32:FindFirstChildWhichIsA("BasePart")
									if not trunk then
										return
									end
								end
							end

							if trunk:IsA("BasePart") then
								if tbl7[v32] then
									local function fn22()
										tbl7[v32]:Destroy()
									end

									pcall(fn22)
									tbl7[v32] = nil
								end

								local v33 = createBillboardGui()
								if v33 then
									local n16 = trunk.Size.Y / 2
									local n17 = -n16 + 1
									local n18 = n16 - 1
									local n19

									if n17 <= n18 then
										n19 = math.clamp(-n16 + 4.5, n17, n18)
									else
										n19 = n16 + 1
									end

									v33.Name = "TreeCustomHealthBar"
									v33.Adornee = trunk
									v33.StudsOffset = Vector3.new(0, n19, 0)
									v33.Enabled = false
									v33.Parent = trunk
									tbl7[v32] = v33
									fn20(v32, v33)

									local function fn22()
										if flag5 then
											fn20(v32, v33)
											return
										end
									end

									local connection2 = v32:GetAttributeChangedSignal("Health"):Connect(fn22)

									local connection3 = v32.AncestryChanged:Connect(function(child, parent)
										if not parent then
											if tbl7[v32] then
												pcall(function()
													tbl7[v32]:Destroy()
												end)

												tbl7[v32] = nil
												return
											end
										end
									end)

									table.insert(tbl8, connection2)
									table.insert(tbl8, connection3)
									return
								end
							end

							return
						end
					end
				end

				local function fn22(arg)
					flag5 = arg
					local v32, v33, v34 = ipairs(tbl8)
					local i_1 = geniter({}, v32, v33, v34)

					for _, v35 in v32, v33, v34 do
						if v35 then
							if typeof(v35.Disconnect) == "function" then
								v35:Disconnect()
							end
						end
					end

					local i_0
					i_1 = i_0
					table.clear(tbl8)
					local v35, v36, v37 = pairs(tbl7)
					i_1 = geniter({}, v35, v36, v37)
					local v38 = table.pack(i_1())

					if v38[1] then
						local v39 = v38[3]
						local v40, n15, fn23, exitTo

						if v39 then
							if v39.Parent then
								v40 = pcall

								fn23 = function()
									v39:Destroy()
								end

								while true do
									v40(fn23)
									exitTo = nil

									while true do
										local v41 = table.pack(i_1())

										if v41[1] then
											v39 = v41[3]

											if v39 then
												if v39.Parent then
													exitTo = 1
													break
												end
											end
										else
											break
										end
									end

									if exitTo == 1 then
										v40 = pcall

										fn23 = function()
											v39:Destroy()
										end

										continue
									end

									break
								end
							else
								local exitTo2 = nil

								while true do
									local v41 = table.pack(i_1())

									if v41[1] then
										v39 = v41[3]

										if v39 then
											if v39.Parent then
												exitTo2 = 1
												break
											end
										end
									else
										break
									end
								end

								if exitTo2 == 1 then
									v40 = pcall

									fn23 = function()
										v39:Destroy()
									end

									while true do
										v40(fn23)
										exitTo = nil

										while true do
											local v41 = table.pack(i_1())

											if v41[1] then
												v39 = v41[3]

												if v39 then
													if v39.Parent then
														exitTo = 1
														break
													end
												end
											else
												break
											end
										end

										if exitTo == 1 then
											v40 = pcall

											fn23 = function()
												v39:Destroy()
											end

											continue
										end

										break
									end
								end
							end
						else
							local exitTo3

							while true do
								exitTo3 = nil

								while true do
									local v41 = table.pack(i_1())

									if v41[1] then
										v39 = v41[3]

										if v39 then
											if v39.Parent then
												exitTo3 = 2
												break
											end
										else
											exitTo3 = 1
											break
										end
									else
										break
									end
								end

								if exitTo3 == 1 then
									continue
								end
								break
							end

							if exitTo3 == 2 then
								v40 = pcall

								fn23 = function()
									v39:Destroy()
								end

								while true do
									v40(fn23)
									exitTo = nil

									while true do
										local v41 = table.pack(i_1())

										if v41[1] then
											v39 = v41[3]

											if v39 then
												if v39.Parent then
													exitTo = 1
													break
												end
											end
										else
											break
										end
									end

									if exitTo == 1 then
										v40 = pcall

										fn23 = function()
											v39:Destroy()
										end

										continue
									end

									break
								end
							end
						end
					end

					i_1 = i_0
					table.clear(tbl7)

					if arg then
						local map = v23:FindFirstChild("Map")

						if map then
							local foliage = map:FindFirstChild("Foliage")

							if foliage then
								local v39, v40, v41 = ipairs(foliage:GetChildren())
								i_1 = geniter({}, v39, v40, v41)

								for _, v42 in v39, v40, v41 do
									fn21(v42)
								end

								i_1 = i_0

								local function fn23(child)
									if flag5 then
										task.wait(0.1)
										fn21(child)
										return
									end
								end

								local connection2 = foliage.ChildAdded:Connect(fn23)
								table.insert(tbl8, connection2)
							end
						end

						local function fn23(descendant)
							if flag5 then
								if descendant:IsA("Model") then
									if descendant:GetAttribute("Resource") ~= "Tree" then
										local v39 = string
										if not v39.find(v39.lower(descendant.Name), "tree", 1, true) then
											return
										end
									end

									task.wait(0.1)
									fn21(descendant)
									return
								end
							end
						end

						local connection2 = v23.DescendantAdded:Connect(fn23)
						table.insert(tbl8, connection2)
						return
					end
				end

				v9:Space()

				v9:Section({
					Title = "Tree Visuals",
					ConfigFlagKey = "Visuals",
					Icon = "eye",
					Box = true,
					BoxBorder = true,
					Opened = true,
				}):Toggle({
					Title = "Tree Health Bar",
					Default = true,
					Value = true,
					Callback = function(arg)
						fn22(arg)
					end,
				})

				fn22(true)
			end

			v9:Space()

			do
				local v32 = v9:Section({
					Title = "Tree Builder",
					ConfigFlagKey = "Settings",
					Icon = "sprout",
					Box = true,
					BoxBorder = true,
					Opened = true,
				})

				v32:Space()

				local function fn20(shape)
					_G.Shape = shape
					fn18()
				end

				v32:Dropdown({
					Title = "Shape",
					Values = {
						"Square",
						"Circle",
						"Spiral",
						"Triangle",
						"Diamond",
						"Heart",
						"Cross",
						"Star",
						"Pentagon",
					},
					Value = "Circle",
					Callback = fn20,
				})

				v32:Slider({
					Title = "Spacing",
					Step = 0.1,
					Value = { Min = 0.2, Max = 10, Default = 1 },
					Callback = function(shapeSpacing)
						_G.ShapeSpacing = shapeSpacing
						fn18()
					end,
				})

				local function fn21(shapeRadius)
					_G.ShapeRadius = shapeRadius
					fn18()
				end

				v32:Slider({
					Title = "Size",
					Step = 1,
					Value = { Min = 5, Max = 200, Default = 20 },
					Callback = fn21,
				})

				v32:Input({
					Title = "Height",
					Value = "4",
					InputIcon = "chevron-up",
					Type = "Input",
					Placeholder = "",
					Callback = function(arg)
						_G.ShapeHeight = tonumber(arg) or 0
						fn18()
					end,
				})

				v32:Dropdown({
					Title = "Speed",
					Values = { "Instant", "Fast", "Normal", "Slow" },
					Value = "Instant",
					Callback = function(plantSpeed)
						_G.PlantSpeed = plantSpeed
					end,
				})

				v32:Dropdown({
					Title = "Origin",
					Values = { "Center", "Player", "Last Planted" },
					Value = "Center",
					Callback = function(positionsChosenShape)
						_G.PositionsChosenShape = positionsChosenShape
						fn18()
					end,
				})

				v32:Toggle({
					Title = "Showcase plant",
					Default = false,
					Callback = function(showcasePlant)
						_G.ShowcasePlant = showcasePlant
						if showcasePlant then
							fn18()
							return
						end
						fn17()
					end,
				})

				v32:Button({
					Title = "Build Plant (Inf Tree)",
					Desc = "Consumes saplings from Items to plant trees in a shape pattern",
					Callback = function()
						local position

						if _G.PositionsChosenShape ~= "Player" then
							if _G.PositionsChosenShape ~= "Last Planted" then
								local mainFire = v23:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire")
								position = mainFire:GetPivot().Position
							elseif _G.LastPlantPos then
								position = _G.LastPlantPos
							else
								position = v23:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPivot().Position
							end
						else
							local character = localPlayer.Character

							if character and character:FindFirstChild("HumanoidRootPart") then
								position = character.HumanoidRootPart.Position
							else
								position = Vector3.zero
							end
						end

						local shape = _G.Shape
						local v33 = getgenv().TreeShapes[shape]

						if v33 then
							local shapeRadius = _G.ShapeRadius or 20
							local shapeSpacing = _G.ShapeSpacing
							local v34 = v33(position, shapeRadius, shapeSpacing or 1)
							local ReplicatedStorage4 = game:GetService("ReplicatedStorage")
							local items4 = v23:FindFirstChild("Items")
							local tempStorage = ReplicatedStorage4:WaitForChild("TempStorage")

							local function fn22()
								if items4 then
									for _, child in pairs(items4:GetChildren()) do
										if child.Name ~= "Sapling" then
											continue
										end

										if child:FindFirstChild("HitBox") then
											if child:HasTag("Plantable") then
												return child
											end
										end
									end

									return nil
								end

								return nil
							end

							local function fn23(arg2)
								local raycastParams = RaycastParams.new()
								local ground = v23.Map:FindFirstChild("Ground")
								local snow = v23.Map:FindFirstChild("Snow")
								local filterDescendantsInstances = {}

								if ground then
									table.insert(filterDescendantsInstances, ground)
								end
								if snow then
									table.insert(filterDescendantsInstances, snow)
								end

								raycastParams.FilterDescendantsInstances = filterDescendantsInstances
								raycastParams.FilterType = Enum.RaycastFilterType.Include
								raycastParams.IgnoreWater = true
								local hit = workspace:Raycast(arg2 + Vector3.new(0, 20, 0), Vector3.new(0, -80, 0), raycastParams)

								if hit then
									local position2 = hit.Position
									if position2 then
										return position2
									end
								end

								return nil
							end

							_G.LastPlantIdx = 0
							local v35, v36, v37 = ipairs(v34)

							local n20 = 0
							local n21 = 0
							local i_1 = geniter({}, v35, v36, v37)
							local t110_208_d1_1 = table.pack(i_1())

							if t110_208_d1_1[1] then
								local v38 = t110_208_d1_1[2]
								local v39 = t110_208_d1_1[3]
								local exitTo6 = nil
								local exitTo5, exitTo3

								while true do
									local v40 = fn22()

									if not v40 then
										exitTo6 = 1
									else
										local vector = Vector3.new
										local x = v39.X
										local shapeHeight = _G.ShapeHeight or 4
										exitTo5 = nil

										while true do
											local v41 = vector(x, shapeHeight, v39.Z)
											local v42 = fn23(v41) or v41
											v40.Parent = tempStorage
											local response = nil

											local function fn24()
												response = ReplicatedStorage4.RemoteEvents.RequestPlantItem:InvokeServer(v40, v42)
											end

											local exitTo, exitTo4, exitTo2, shapeHeight2, v43, v44, fn25

											if pcall(fn24) then
												exitTo = nil
												exitTo4 = nil

												while true do
													if response and response.Success then
														n20 += 1
														_G.LastPlantPos = v42
														_G.LastPlantIdx = v38
													else
														n21 += 1
													end

													if _G.PlantSpeed ~= "Fast" then
														if _G.PlantSpeed ~= "Normal" then
															exitTo4 = 2
															break
														else
															exitTo3 = nil

															while true do
																task.wait(0.05)
																exitTo2 = nil

																while true do
																	local v45 = table.pack(i_1())

																	if v45[1] then
																		v38 = v45[2]
																		v39 = v45[3]
																		v40 = fn22()

																		if not v40 then
																			exitTo2 = 1
																			break
																		else
																			vector = Vector3.new
																			x = v39.X
																			shapeHeight2 = _G.ShapeHeight

																			if shapeHeight2 then
																				v43 = vector(x, shapeHeight2, v39.Z)
																				v44 = fn23(v43)
																				v42 = v44 or v43
																				v40.Parent = tempStorage
																				response = nil

																				fn25 = function()
																					response = ReplicatedStorage4.RemoteEvents.RequestPlantItem:InvokeServer(v40, v42)
																				end

																				if pcall(fn25) then
																					exitTo2 = 3
																					break
																				else
																					n21 += 1

																					if _G.PlantSpeed ~= "Fast" then
																						if _G.PlantSpeed ~= "Normal" then
																							if _G.PlantSpeed == "Slow" then
																								task.wait(0.1)
																							end
																						else
																							exitTo2 = 5
																							break
																						end
																					else
																						exitTo2 = 4
																						break
																					end
																				end
																			else
																				exitTo2 = 2
																				break
																			end
																		end
																	else
																		break
																	end
																end

																if exitTo2 == 1 then
																	exitTo3 = 1
																	break
																elseif exitTo2 == 2 then
																	exitTo3 = 2
																	break
																elseif exitTo2 == 3 then
																	exitTo3 = 3
																	break
																elseif exitTo2 == 4 then
																	exitTo3 = 4
																	break
																elseif exitTo2 == 5 then
																	continue
																end

																break
															end

															if exitTo3 == 1 then
																exitTo4 = 3
																break
															elseif exitTo3 == 2 then
																exitTo4 = 4
																break
															elseif exitTo3 == 3 then
																continue
															end
														end
													else
														exitTo4 = 1
														break
													end

													break
												end

												if exitTo4 == 1 then
													exitTo = 1

													if exitTo == 1 then
														exitTo5 = 1
														break
													elseif exitTo == 2 then
														exitTo5 = 2
														break
													elseif exitTo == 3 then
														exitTo5 = 3
														break
													elseif exitTo == 4 then
														shapeHeight = 4
														continue
													end
												elseif exitTo4 == 2 then
													exitTo = 2

													if exitTo == 1 then
														exitTo5 = 1
														break
													elseif exitTo == 2 then
														exitTo5 = 2
														break
													elseif exitTo == 3 then
														exitTo5 = 3
														break
													elseif exitTo == 4 then
														shapeHeight = 4
														continue
													end
												elseif exitTo4 == 3 then
													exitTo = 3

													if exitTo == 1 then
														exitTo5 = 1
														break
													elseif exitTo == 2 then
														exitTo5 = 2
														break
													elseif exitTo == 3 then
														exitTo5 = 3
														break
													elseif exitTo == 4 then
														shapeHeight = 4
														continue
													end
												elseif exitTo4 == 4 then
													exitTo = 4

													if exitTo == 1 then
														exitTo5 = 1
														break
													elseif exitTo == 2 then
														exitTo5 = 2
														break
													elseif exitTo == 3 then
														exitTo5 = 3
														break
													elseif exitTo == 4 then
														shapeHeight = 4
														continue
													end
												elseif exitTo3 == 4 then
													exitTo = 1

													if exitTo == 1 then
														exitTo5 = 1
														break
													elseif exitTo == 2 then
														exitTo5 = 2
														break
													elseif exitTo == 3 then
														exitTo5 = 3
														break
													elseif exitTo == 4 then
														shapeHeight = 4
														continue
													end
												elseif exitTo == 1 then
													exitTo5 = 1
													break
												elseif exitTo == 2 then
													exitTo5 = 2
													break
												elseif exitTo == 3 then
													exitTo5 = 3
													break
												elseif exitTo == 4 then
													shapeHeight = 4
													continue
												end
											else
												n21 += 1

												if _G.PlantSpeed ~= "Fast" then
													if _G.PlantSpeed ~= "Normal" then
														exitTo5 = 2
														break
													else
														local exitTo8 = nil

														while true do
															task.wait(0.05)
															local exitTo7 = nil

															while true do
																local v45 = table.pack(i_1())

																if v45[1] then
																	v38 = v45[2]
																	v39 = v45[3]
																	v40 = fn22()

																	if not v40 then
																		exitTo7 = 1
																		break
																	else
																		vector = Vector3.new
																		x = v39.X
																		shapeHeight2 = _G.ShapeHeight

																		if shapeHeight2 then
																			v43 = vector(x, shapeHeight2, v39.Z)
																			v44 = fn23(v43)
																			v42 = v44 or v43
																			v40.Parent = tempStorage
																			response = nil

																			fn25 = function()
																				response = ReplicatedStorage4.RemoteEvents.RequestPlantItem:InvokeServer(v40, v42)
																			end

																			if pcall(fn25) then
																				exitTo7 = 3
																				break
																			else
																				n21 += 1

																				if _G.PlantSpeed ~= "Fast" then
																					if _G.PlantSpeed ~= "Normal" then
																						if _G.PlantSpeed == "Slow" then
																							task.wait(0.1)
																						end
																					else
																						exitTo7 = 5
																						break
																					end
																				else
																					exitTo7 = 4
																					break
																				end
																			end
																		else
																			exitTo7 = 2
																			break
																		end
																	end
																else
																	break
																end
															end

															if exitTo7 == 1 then
																exitTo8 = 1
																break
															elseif exitTo7 == 2 then
																exitTo8 = 2
																break
															elseif exitTo7 == 3 then
																exitTo8 = 3
																break
															elseif exitTo7 == 4 then
																exitTo8 = 4
																break
															elseif exitTo7 == 5 then
																continue
															end

															break
														end

														if exitTo8 == 1 then
															exitTo5 = 3
															break
														elseif exitTo8 == 2 then
															shapeHeight = 4
															continue
														elseif exitTo8 == 3 then
															exitTo = nil
															exitTo4 = nil

															while true do
																if response and response.Success then
																	n20 += 1
																	_G.LastPlantPos = v42
																	_G.LastPlantIdx = v38
																else
																	n21 += 1
																end

																if _G.PlantSpeed ~= "Fast" then
																	if _G.PlantSpeed ~= "Normal" then
																		exitTo4 = 2
																		break
																	else
																		exitTo3 = nil

																		while true do
																			task.wait(0.05)
																			exitTo2 = nil

																			while true do
																				local v45 = table.pack(i_1())

																				if v45[1] then
																					v38 = v45[2]
																					v39 = v45[3]
																					v40 = fn22()

																					if not v40 then
																						exitTo2 = 1
																						break
																					else
																						vector = Vector3.new
																						x = v39.X
																						shapeHeight2 = _G.ShapeHeight

																						if shapeHeight2 then
																							v43 = vector(x, shapeHeight2, v39.Z)
																							v44 = fn23(v43)
																							v42 = v44 or v43
																							v40.Parent = tempStorage
																							response = nil

																							fn25 = function()
																								response = ReplicatedStorage4.RemoteEvents.RequestPlantItem:InvokeServer(v40, v42)
																							end

																							if pcall(fn25) then
																								exitTo2 = 3
																								break
																							else
																								n21 += 1

																								if _G.PlantSpeed ~= "Fast" then
																									if _G.PlantSpeed ~= "Normal" then
																										if _G.PlantSpeed == "Slow" then
																											task.wait(0.1)
																										end
																									else
																										exitTo2 = 5
																										break
																									end
																								else
																									exitTo2 = 4
																									break
																								end
																							end
																						else
																							exitTo2 = 2
																							break
																						end
																					end
																				else
																					break
																				end
																			end

																			if exitTo2 == 1 then
																				exitTo3 = 1
																				break
																			elseif exitTo2 == 2 then
																				exitTo3 = 2
																				break
																			elseif exitTo2 == 3 then
																				exitTo3 = 3
																				break
																			elseif exitTo2 == 4 then
																				exitTo3 = 4
																				break
																			elseif exitTo2 == 5 then
																				continue
																			end

																			break
																		end

																		if exitTo3 == 1 then
																			exitTo4 = 3
																			break
																		elseif exitTo3 == 2 then
																			exitTo4 = 4
																			break
																		elseif exitTo3 == 3 then
																			continue
																		end
																	end
																else
																	exitTo4 = 1
																	break
																end

																break
															end

															if exitTo4 == 1 then
																exitTo = 1

																if exitTo == 1 then
																	exitTo5 = 1
																	break
																elseif exitTo == 2 then
																	exitTo5 = 2
																	break
																elseif exitTo == 3 then
																	exitTo5 = 3
																	break
																elseif exitTo == 4 then
																	shapeHeight = 4
																	continue
																end
															elseif exitTo4 == 2 then
																exitTo = 2

																if exitTo == 1 then
																	exitTo5 = 1
																	break
																elseif exitTo == 2 then
																	exitTo5 = 2
																	break
																elseif exitTo == 3 then
																	exitTo5 = 3
																	break
																elseif exitTo == 4 then
																	shapeHeight = 4
																	continue
																end
															elseif exitTo4 == 3 then
																exitTo = 3

																if exitTo == 1 then
																	exitTo5 = 1
																	break
																elseif exitTo == 2 then
																	exitTo5 = 2
																	break
																elseif exitTo == 3 then
																	exitTo5 = 3
																	break
																elseif exitTo == 4 then
																	shapeHeight = 4
																	continue
																end
															elseif exitTo4 == 4 then
																exitTo = 4

																if exitTo == 1 then
																	exitTo5 = 1
																	break
																elseif exitTo == 2 then
																	exitTo5 = 2
																	break
																elseif exitTo == 3 then
																	exitTo5 = 3
																	break
																elseif exitTo == 4 then
																	shapeHeight = 4
																	continue
																end
															elseif exitTo3 == 4 then
																exitTo = 1

																if exitTo == 1 then
																	exitTo5 = 1
																	break
																elseif exitTo == 2 then
																	exitTo5 = 2
																	break
																elseif exitTo == 3 then
																	exitTo5 = 3
																	break
																elseif exitTo == 4 then
																	shapeHeight = 4
																	continue
																end
															elseif exitTo == 1 then
																exitTo5 = 1
																break
															elseif exitTo == 2 then
																exitTo5 = 2
																break
															elseif exitTo == 3 then
																exitTo5 = 3
																break
															elseif exitTo == 4 then
																shapeHeight = 4
																continue
															end
														else
															if exitTo8 == 4 then
																exitTo5 = 1
															end

															break
														end
													end
												else
													exitTo5 = 1
													break
												end
											end

											break
										end

										if exitTo5 == 1 then
											task.wait(0.02)
											local v41 = table.pack(i_1())

											if v41[1] then
												v38 = v41[2]
												v39 = v41[3]
												continue
											end
										elseif exitTo5 == 2 then
											if _G.PlantSpeed == "Slow" then
												task.wait(0.1)
											end
											local v41 = table.pack(i_1())

											if v41[1] then
												v38 = v41[2]
												v39 = v41[3]
												continue
											end
										else
											exitTo6 = 2
											break
										end
									end
									break
								end

								if exitTo6 == 1 then
									local v40 = _G
									local vector = Vector3.new
									local x = v39.X
									local shapeHeight = _G.ShapeHeight or 4
									v40.LastPlantPos = vector(x, shapeHeight, v39.Z)
									_G.LastPlantIdx = v38
									fn4("Tree", "No more saplings! Planted " .. n20 .. ". Last pos saved.", "warning", 3)
								elseif exitTo6 == 2 then
									if exitTo5 == 3 then
										_G.LastPlantPos = Vector3.new(v39.X, _G.ShapeHeight or 4, v39.Z)
										_G.LastPlantIdx = v38
										fn4("Tree", "No more saplings! Planted " .. n20 .. ". Last pos saved.", "warning", 3)
									end
								end
							end

							local i_0
							i_1 = i_0
							local v38 = fn4
							local str

							if n21 > 0 then
								str = ", " .. n21 .. " failed"
							else
								str = ""
							end

							v38("Tree", "Planted " .. n20 .. " trees" .. str, "check", 4)
							return
						end
					end,
				})
			end

			local v32 = _G
			v32.Speed = 27
			v32.SpeedT = false
			v32.JumpPower = 50
			v32.JumpPowerT = false
			RunService.Heartbeat:Wait()
			local v33

			v33 = v7:Section({
				Title = "Movement",
				ConfigFlagKey = "Player",
				Icon = "user",
				Box = true,
				BoxBorder = true,
				Opened = true,
			})

			v33:Slider({
				Title = "Set WalkSpeed",
				Step = 1,
				Value = { Min = 27, Max = 430, Default = 27 },
				Callback = function(speed)
					_G.Speed = speed
				end,
			})

			v33:Toggle({
				Title = "Auto WalkSpeed",
				Type = "Toggle",
				Default = false,
				Callback = function(speedT)
					_G.SpeedT = speedT

					while _G.SpeedT do
						if game:GetService("Players").LocalPlayer.Character then
							if game:GetService("Players").LocalPlayer.Character:FindFirstChild("Humanoid") then
								local speed = _G.Speed
								game:GetService("Players").LocalPlayer.Character.Humanoid.WalkSpeed = speed
							end
						end

						task.wait()
					end
				end,
			})

			v33:Slider({
				Title = "Set JumpPower",
				Step = 1,
				Value = { Min = 27, Max = 320, Default = 50 },
				Callback = function(jumpPower)
					_G.JumpPower = jumpPower

					if _G.JumpPowerT then
						local character = localPlayer.Character

						if character then
							if character:FindFirstChildOfClass("Humanoid") then
								local humanoid = character:FindFirstChildOfClass("Humanoid")
								if humanoid.UseJumpPower then
									humanoid.JumpPower = _G.JumpPower
									return
								end
								humanoid.JumpHeight = _G.JumpPower
								return
							end
						end

						return
					end
				end,
			})

			v33:Toggle({
				Title = "Auto JumpPower",
				Type = "Toggle",
				Default = false,
				Callback = function(jumpPowerT)
					_G.JumpPowerT = jumpPowerT

					local function fn20(arg)
						if arg then
							if arg.UseJumpPower then
								arg.JumpPower = _G.JumpPower
								return
							end
							arg.JumpHeight = _G.JumpPower
							return
						end
					end

					if jumpPowerT then
						if localPlayer.Character then
							if localPlayer.Character:FindFirstChildOfClass("Humanoid") then
								fn20(localPlayer.Character:FindFirstChildOfClass("Humanoid"))
							end
						end

						localPlayer.CharacterAdded:Connect(function(character)
							local humanoid = character:WaitForChild("Humanoid", 9e9)
							task.wait(0.05)
							fn20(humanoid)
						end)

						return
					end
				end,
			})

			do
				local v34 = game
				local localPlayer3 = v34.Players.LocalPlayer
				local UserInputService2 = v34:GetService("UserInputService")
				local currentCamera = workspace.CurrentCamera
				local character = localPlayer3.Character
				local humanoid, humanoidRootPart, flag5
				local flag6, v35

				if not character then
					character = localPlayer3.CharacterAdded:Wait()
				end
				humanoid = character:WaitForChild("Humanoid")
				humanoidRootPart = character:WaitForChild("HumanoidRootPart")
				flag6 = false

				if UserInputService2 then
					v35 = Enum
					flag5 = table.find({ v35.Platform.Android, v35.Platform.IOS }, UserInputService2:GetPlatform()) ~= nil
				else
					flag5 = flag6
				end

				local tbl7 = { f = 0, b = 0, l = 0, r = 0 }

				UserInputService2.InputBegan:Connect(function(input, gameProcessed)
					local v36 = input
					if gameProcessed then
						return
					end

					if _G.SetSpeedFly then
						if type(_G.SetSpeedFly) == "number" then
							if v36.KeyCode ~= Enum.KeyCode.W then
								if v36.KeyCode ~= Enum.KeyCode.S then
									if v36.KeyCode ~= Enum.KeyCode.A then
										if v36.KeyCode == Enum.KeyCode.D then
											tbl7.r = _G.SetSpeedFly
										end
									else
										tbl7.l = -_G.SetSpeedFly
									end
								else
									tbl7.b = -_G.SetSpeedFly
								end

								return
							end

							tbl7.f = _G.SetSpeedFly
							return
						end
					end
				end)

				UserInputService2.InputEnded:Connect(function(input, gameProcessed)
					if gameProcessed then
						return
					end

					if input.KeyCode == Enum.KeyCode.W then
						tbl7.f = 0
						return
					end

					if input.KeyCode ~= Enum.KeyCode.S then
						if input.KeyCode ~= Enum.KeyCode.A then
							if input.KeyCode == Enum.KeyCode.D then
								tbl7.r = 0
							end
							return
						end

						tbl7.l = 0
						return
					end

					tbl7.b = 0
				end)

				local v36 = _G
				v36.SetSpeedFly = 100
				v36.StartFly = false

				local tbl8 = { Active = false, PreviousPlatformStand = false, Velocity = nil, Gyro = nil }

				Fly = function(startFly)
					local v37 = _G
					v37.StartFly = startFly

					if v37.StartFly then
						if not tbl8.Active then
							local v38 = tbl8
							v38.Active = true
							v38.PreviousPlatformStand = humanoid.PlatformStand
						end

						while _G.StartFly do
							local bodyVelocity, bodyGyro, v38

							if tbl8.Velocity and tbl8.Velocity.Parent and tbl8.Gyro then
								if tbl8.Gyro.Parent then
									local velocity = tbl8.Velocity
									local gyro = tbl8.Gyro
									velocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
									gyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
									humanoid.PlatformStand = true
									gyro.CFrame = CFrame.new(humanoidRootPart.Position, humanoidRootPart.Position + currentCamera.CFrame.LookVector)
									local vector

									if flag5 then
										local moveVector = require(localPlayer3.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule")):GetMoveVector()
										vector = Vector3.zero

										if moveVector.Magnitude > 0 then
											vector = (currentCamera.CFrame.RightVector * moveVector.X + currentCamera.CFrame.LookVector * -moveVector.Z) * _G.SetSpeedFly
										end
									else
										vector = currentCamera.CFrame.LookVector * (tbl7.f + tbl7.b) + currentCamera.CFrame.RightVector * (tbl7.r + tbl7.l)
									end

									velocity.Velocity = vector
								else
									bodyVelocity = Instance.new("BodyVelocity")
									bodyGyro = Instance.new("BodyGyro")
									bodyVelocity.Name = "VelocityHandler"
									bodyVelocity.Parent = humanoidRootPart
									bodyVelocity.MaxForce = Vector3.zero
									bodyVelocity.Velocity = Vector3.zero
									bodyGyro.Name = "GyroHandler"
									bodyGyro.Parent = humanoidRootPart
									bodyGyro.MaxTorque = Vector3.zero
									bodyGyro.P = 1000
									bodyGyro.D = 50
									v38 = tbl8
									v38.Velocity = bodyVelocity
									v38.Gyro = bodyGyro
								end
							else
								bodyVelocity = Instance.new("BodyVelocity")
								bodyGyro = Instance.new("BodyGyro")
								bodyVelocity.Name = "VelocityHandler"
								bodyVelocity.Parent = humanoidRootPart
								bodyVelocity.MaxForce = Vector3.zero
								bodyVelocity.Velocity = Vector3.zero
								bodyGyro.Name = "GyroHandler"
								bodyGyro.Parent = humanoidRootPart
								bodyGyro.MaxTorque = Vector3.zero
								bodyGyro.P = 1000
								bodyGyro.D = 50
								v38 = tbl8
								v38.Velocity = bodyVelocity
								v38.Gyro = bodyGyro
								task.wait()
								continue
							end

							task.wait()
						end

						return
					end

					if tbl8.Active then
						if tbl8.Velocity then
							if tbl8.Velocity.Parent then
								tbl8.Velocity:Destroy()
							end
						end

						if tbl8.Gyro then
							if tbl8.Gyro.Parent then
								tbl8.Gyro:Destroy()
							end
						end

						humanoid.PlatformStand = tbl8.PreviousPlatformStand == true
						local v38 = tbl8
						v38.Active = false
						v38.Velocity = nil
						v38.Gyro = nil
						return
					end
				end
			end

			v33:Slider({
				Title = "Set Fly Speed",
				Step = 1,
				Value = { Min = 30, Max = 500, Default = 100 },
				Callback = function(setSpeedFly)
					_G.SetSpeedFly = setSpeedFly
				end,
			})

			v33:Toggle({
				Title = "Fly Toggle",
				Type = "Toggle",
				Default = false,
				Callback = function(arg)
					Fly(arg)
				end,
			})

			do
				local tbl7 = nil

				local function fn20(noclipCharacter)
					_G.NoclipCharacter = noclipCharacter

					if _G.NoclipCharacter then
						tbl7 = {}
						local character = game.Players.LocalPlayer.Character

						if character then
							for _, child in ipairs(character:GetChildren()) do
								if child:IsA("BasePart") then
									tbl7[child] = child.CanCollide
								end
							end
						end

						while _G.NoclipCharacter do
							local character2 = game.Players.LocalPlayer.Character

							if character2 then
								for _, child in pairs(character2:GetChildren()) do
									if child:IsA("BasePart") then
										if tbl7[child] == nil then
											tbl7[child] = child.CanCollide
										end

										if child.CanCollide == true then
											child.CanCollide = false
										end
									end
								end
							end

							task.wait()
						end

						return
					end

					if tbl7 then
						for k, v34 in pairs(tbl7) do
							if k then
								if k.Parent then
									k.CanCollide = v34
								end
							end
						end

						tbl7 = nil
						return
					end
				end

				v33:Toggle({ Title = "Noclip", Type = "Toggle", Default = false, Callback = fn20 })
			end

			v8:Space()

			do
				local v34 = v8:Section({
					Title = "Player Trap",
					ConfigFlagKey = "Trap",
					Icon = "skull",
					Box = true,
					BoxBorder = true,
					Opened = true,
				})

				v34:Paragraph({
					Title = "How to use",
					Desc = "You need a Bear Trap to kill people. Place one nearby, then select a player and toggle kill.",
					Image = "info",
					ImageSize = 20,
					Locked = false,
				})

				v34:Space()

				local tbl7 = {}
				local v35, v36, v37 = ipairs(game:GetService("Players"):GetPlayers())

				i_1 = geniter({}, v35, v36, v37)

				for _, v38 in v35, v36, v37 do
					table.insert(tbl7, v38.Name)
				end

				v34:Dropdown({
					Title = "choose player",
					Values = tbl7,
					Value = "None",
					Callback = function(playersTrollChoseCharacter)
						_G.PlayersTrollChoseCharacter = playersTrollChoseCharacter
					end,
				})

				local function fn20(autoTrapPlayers)
					_G.AutoTrapPlayers = autoTrapPlayers

					if autoTrapPlayers then
						task.spawn(function()
							while _G.AutoTrapPlayers do
								local v38 = game.Players[_G.PlayersTrollChoseCharacter]

								if v38 then
									if v38.Character then
										local humanoidRootPart = v38.Character:FindFirstChild("HumanoidRootPart")

										if humanoidRootPart then
											for _, descendant in ipairs(workspace:GetDescendants()) do
												if descendant.Name == "Bear Trap" then
													if descendant:IsA("Model") then
														if descendant.PrimaryPart then
															if descendant.Parent.Name == "Structures" then
																local primaryPart = descendant.PrimaryPart

																if primaryPart then
																	local function fn21()
																		sethiddenproperty(primaryPart, "NetworkOwnershipRule", Enum.NetworkOwnership.Manual)
																	end

																	pcall(fn21)
																	getgenv().Network = getgenv().Network or { BaseParts = {}, Velocity = Vector3.new(14, 14, 14) }

																	if not table.find(getgenv().Network.BaseParts, primaryPart) then
																		table.insert(getgenv().Network.BaseParts, primaryPart)
																	end

																	descendant:PivotTo(humanoidRootPart.CFrame * CFrame.new(0, 0, -1))
																	task.wait(0.05)
																	game.ReplicatedStorage.RemoteEvents.RequestStartDraggingItem:FireServer(descendant)
																	local proximityPrompt = descendant:FindFirstChildWhichIsA("ProximityPrompt", true)

																	if proximityPrompt then
																		fireproximityprompt(proximityPrompt)
																	end

																	task.wait(0.05)
																	game.ReplicatedStorage.RemoteEvents.StopDraggingItem:FireServer(descendant)
																	local find = table.find
																	table.remove(getgenv().Network.BaseParts, find(getgenv().Network.BaseParts, primaryPart))

																	local function fn22()
																		sethiddenproperty(primaryPart, "NetworkOwnershipRule", Enum.NetworkOwnership.Automatic)
																	end

																	pcall(fn22)
																end
															end
														end
													end
												end
											end

											task.wait(0.1)
										else
											task.wait(0.5)
										end

										continue
									end
								end

								task.wait(0.5)
							end
						end)

						return
					end
				end

				v34:Toggle({ Title = "Kill player", Type = "Toggle", Default = false, Callback = fn20 })
			end

			v8:Space()

			v8:Section({
				Title = "Fun",
				ConfigFlagKey = "Fun",
				Icon = "sparkles",
				Box = true,
				BoxBorder = true,
				Opened = true,
			}):Paragraph({ Title = "soon", Desc = "coming soon", Icon = "lock", Locked = true })

			v8:Space()

			v19 = v8:Section({
				Title = "World & Performance",
				ConfigFlagKey = "Others",
				Icon = "ellipsis",
				Box = true,
				BoxBorder = true,
				Opened = true,
			})

			v19:Space()

			v19:Button({
				Title = "Hide Big Trees",
				Callback = function()
					if workspace:FindFirstChild("Map") then
						local foliage = workspace.Map:FindFirstChild("Foliage")

						if foliage then
							local n15 = 0

							for _, child in ipairs(foliage:GetChildren()) do
								if child.Name ~= "TreeBig1" then
									if child.Name ~= "TreeBig2" then
										if child.Name ~= "TreeBig3" then
											continue
										end
									end
								end

								child:Destroy()
								n15 += 1
							end

							fn4("Hide Big Trees", n15 .. " big trees removed.", "check", 3)
							return
						end
					end
				end,
			})

			do
				local tbl7 = { "Anvil Base", "Anvil Back", "Anvil Front" }

				v19:Button({
					Title = "Bring Anvil to Workshop",
					Callback = function()
						task.spawn(function()
							local functional = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")
							local anvilHologram, functional2, exitTo, functional3, functional4, exitTo2

							if functional then
								anvilHologram = functional:FindFirstChild("AnvilHologram")

								if not anvilHologram then
									functional2 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

									if functional2 then
										anvilHologram = functional2:FindFirstChild("AnvilHologram")

										if not anvilHologram then
											warn("Không tìm thấy AnvilHologram ở cả hai khu vực, đợi hoặc kiểm tra map...")
											exitTo = nil

											while true do
												task.wait(0.5)
												functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

												if functional3 then
													exitTo = 1
												else
													functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

													if functional4 then
														anvilHologram = functional4:FindFirstChild("AnvilHologram")
														if not anvilHologram then
															continue
														end
													else
														continue
													end
												end
												break
											end

											if exitTo == 1 then
												anvilHologram = functional3:FindFirstChild("AnvilHologram")

												if not anvilHologram then
													functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

													if functional4 then
														anvilHologram = functional4:FindFirstChild("AnvilHologram")

														if not anvilHologram then
															exitTo2 = nil

															while true do
																task.wait(0.5)
																functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																if functional3 then
																	exitTo2 = 1
																else
																	functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																	if functional4 then
																		anvilHologram = functional4:FindFirstChild("AnvilHologram")
																		if not anvilHologram then
																			continue
																		end
																	else
																		continue
																	end
																end
																break
															end

															if exitTo2 == 1 then
																anvilHologram = functional3:FindFirstChild("AnvilHologram")

																if not anvilHologram then
																	while true do
																		functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																		if functional4 then
																			anvilHologram = functional4:FindFirstChild("AnvilHologram")

																			if not anvilHologram then
																				exitTo2 = nil

																				while true do
																					task.wait(0.5)
																					functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																					if functional3 then
																						exitTo2 = 1
																					else
																						functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																						if functional4 then
																							anvilHologram = functional4:FindFirstChild("AnvilHologram")
																							if not anvilHologram then
																								continue
																							end
																						else
																							continue
																						end
																					end
																					break
																				end

																				if exitTo2 == 1 then
																					anvilHologram = functional3:FindFirstChild("AnvilHologram")
																					if not anvilHologram then
																						continue
																					end
																				end
																			end
																		else
																			exitTo2 = nil

																			while true do
																				task.wait(0.5)
																				functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																				if functional3 then
																					exitTo2 = 1
																				else
																					functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																					if functional4 then
																						anvilHologram = functional4:FindFirstChild("AnvilHologram")
																						if not anvilHologram then
																							continue
																						end
																					else
																						continue
																					end
																				end
																				break
																			end

																			if exitTo2 == 1 then
																				anvilHologram = functional3:FindFirstChild("AnvilHologram")
																				if not anvilHologram then
																					continue
																				end
																			end
																		end
																		break
																	end
																end
															end
														end
													else
														exitTo2 = nil

														while true do
															task.wait(0.5)
															functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

															if functional3 then
																exitTo2 = 1
															else
																functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																if functional4 then
																	anvilHologram = functional4:FindFirstChild("AnvilHologram")
																	if not anvilHologram then
																		continue
																	end
																else
																	continue
																end
															end
															break
														end

														if exitTo2 == 1 then
															anvilHologram = functional3:FindFirstChild("AnvilHologram")

															if not anvilHologram then
																while true do
																	functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																	if functional4 then
																		anvilHologram = functional4:FindFirstChild("AnvilHologram")

																		if not anvilHologram then
																			exitTo2 = nil

																			while true do
																				task.wait(0.5)
																				functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																				if functional3 then
																					exitTo2 = 1
																				else
																					functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																					if functional4 then
																						anvilHologram = functional4:FindFirstChild("AnvilHologram")
																						if not anvilHologram then
																							continue
																						end
																					else
																						continue
																					end
																				end
																				break
																			end

																			if exitTo2 == 1 then
																				anvilHologram = functional3:FindFirstChild("AnvilHologram")
																				if not anvilHologram then
																					continue
																				end
																			end
																		end
																	else
																		exitTo2 = nil

																		while true do
																			task.wait(0.5)
																			functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																			if functional3 then
																				exitTo2 = 1
																			else
																				functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																				if functional4 then
																					anvilHologram = functional4:FindFirstChild("AnvilHologram")
																					if not anvilHologram then
																						continue
																					end
																				else
																					continue
																				end
																			end
																			break
																		end

																		if exitTo2 == 1 then
																			anvilHologram = functional3:FindFirstChild("AnvilHologram")
																			if not anvilHologram then
																				continue
																			end
																		end
																	end
																	break
																end
															end
														end
													end
												end
											end
										end
									else
										warn("Không tìm thấy AnvilHologram ở cả hai khu vực, đợi hoặc kiểm tra map...")
										local exitTo3 = nil

										while true do
											task.wait(0.5)
											functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

											if functional3 then
												exitTo3 = 1
											else
												functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

												if functional4 then
													anvilHologram = functional4:FindFirstChild("AnvilHologram")
													if not anvilHologram then
														continue
													end
												else
													continue
												end
											end
											break
										end

										if exitTo3 == 1 then
											anvilHologram = functional3:FindFirstChild("AnvilHologram")

											if not anvilHologram then
												functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

												if functional4 then
													anvilHologram = functional4:FindFirstChild("AnvilHologram")

													if not anvilHologram then
														exitTo2 = nil

														while true do
															task.wait(0.5)
															functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

															if functional3 then
																exitTo2 = 1
															else
																functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																if functional4 then
																	anvilHologram = functional4:FindFirstChild("AnvilHologram")
																	if not anvilHologram then
																		continue
																	end
																else
																	continue
																end
															end
															break
														end

														if exitTo2 == 1 then
															anvilHologram = functional3:FindFirstChild("AnvilHologram")

															if not anvilHologram then
																while true do
																	functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																	if functional4 then
																		anvilHologram = functional4:FindFirstChild("AnvilHologram")

																		if not anvilHologram then
																			exitTo2 = nil

																			while true do
																				task.wait(0.5)
																				functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																				if functional3 then
																					exitTo2 = 1
																				else
																					functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																					if functional4 then
																						anvilHologram = functional4:FindFirstChild("AnvilHologram")
																						if not anvilHologram then
																							continue
																						end
																					else
																						continue
																					end
																				end
																				break
																			end

																			if exitTo2 == 1 then
																				anvilHologram = functional3:FindFirstChild("AnvilHologram")
																				if not anvilHologram then
																					continue
																				end
																			end
																		end
																	else
																		exitTo2 = nil

																		while true do
																			task.wait(0.5)
																			functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																			if functional3 then
																				exitTo2 = 1
																			else
																				functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																				if functional4 then
																					anvilHologram = functional4:FindFirstChild("AnvilHologram")
																					if not anvilHologram then
																						continue
																					end
																				else
																					continue
																				end
																			end
																			break
																		end

																		if exitTo2 == 1 then
																			anvilHologram = functional3:FindFirstChild("AnvilHologram")
																			if not anvilHologram then
																				continue
																			end
																		end
																	end
																	break
																end
															end
														end
													end
												else
													exitTo2 = nil

													while true do
														task.wait(0.5)
														functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

														if functional3 then
															exitTo2 = 1
														else
															functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

															if functional4 then
																anvilHologram = functional4:FindFirstChild("AnvilHologram")
																if not anvilHologram then
																	continue
																end
															else
																continue
															end
														end
														break
													end

													if exitTo2 == 1 then
														anvilHologram = functional3:FindFirstChild("AnvilHologram")

														if not anvilHologram then
															while true do
																functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																if functional4 then
																	anvilHologram = functional4:FindFirstChild("AnvilHologram")

																	if not anvilHologram then
																		exitTo2 = nil

																		while true do
																			task.wait(0.5)
																			functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																			if functional3 then
																				exitTo2 = 1
																			else
																				functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																				if functional4 then
																					anvilHologram = functional4:FindFirstChild("AnvilHologram")
																					if not anvilHologram then
																						continue
																					end
																				else
																					continue
																				end
																			end
																			break
																		end

																		if exitTo2 == 1 then
																			anvilHologram = functional3:FindFirstChild("AnvilHologram")
																			if not anvilHologram then
																				continue
																			end
																		end
																	end
																else
																	exitTo2 = nil

																	while true do
																		task.wait(0.5)
																		functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																		if functional3 then
																			exitTo2 = 1
																		else
																			functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																			if functional4 then
																				anvilHologram = functional4:FindFirstChild("AnvilHologram")
																				if not anvilHologram then
																					continue
																				end
																			else
																				continue
																			end
																		end
																		break
																	end

																	if exitTo2 == 1 then
																		anvilHologram = functional3:FindFirstChild("AnvilHologram")
																		if not anvilHologram then
																			continue
																		end
																	end
																end
																break
															end
														end
													end
												end
											end
										end
									end
								end
							else
								functional2 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

								if functional2 then
									anvilHologram = functional2:FindFirstChild("AnvilHologram")

									if not anvilHologram then
										warn("Không tìm thấy AnvilHologram ở cả hai khu vực, đợi hoặc kiểm tra map...")
										exitTo = nil

										while true do
											task.wait(0.5)
											functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

											if functional3 then
												exitTo = 1
											else
												functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

												if functional4 then
													anvilHologram = functional4:FindFirstChild("AnvilHologram")
													if not anvilHologram then
														continue
													end
												else
													continue
												end
											end
											break
										end

										if exitTo == 1 then
											anvilHologram = functional3:FindFirstChild("AnvilHologram")

											if not anvilHologram then
												functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

												if functional4 then
													anvilHologram = functional4:FindFirstChild("AnvilHologram")

													if not anvilHologram then
														exitTo2 = nil

														while true do
															task.wait(0.5)
															functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

															if functional3 then
																exitTo2 = 1
															else
																functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																if functional4 then
																	anvilHologram = functional4:FindFirstChild("AnvilHologram")
																	if not anvilHologram then
																		continue
																	end
																else
																	continue
																end
															end
															break
														end

														if exitTo2 == 1 then
															anvilHologram = functional3:FindFirstChild("AnvilHologram")

															if not anvilHologram then
																while true do
																	functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																	if functional4 then
																		anvilHologram = functional4:FindFirstChild("AnvilHologram")

																		if not anvilHologram then
																			exitTo2 = nil

																			while true do
																				task.wait(0.5)
																				functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																				if functional3 then
																					exitTo2 = 1
																				else
																					functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																					if functional4 then
																						anvilHologram = functional4:FindFirstChild("AnvilHologram")
																						if not anvilHologram then
																							continue
																						end
																					else
																						continue
																					end
																				end
																				break
																			end

																			if exitTo2 == 1 then
																				anvilHologram = functional3:FindFirstChild("AnvilHologram")
																				if not anvilHologram then
																					continue
																				end
																			end
																		end
																	else
																		exitTo2 = nil

																		while true do
																			task.wait(0.5)
																			functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																			if functional3 then
																				exitTo2 = 1
																			else
																				functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																				if functional4 then
																					anvilHologram = functional4:FindFirstChild("AnvilHologram")
																					if not anvilHologram then
																						continue
																					end
																				else
																					continue
																				end
																			end
																			break
																		end

																		if exitTo2 == 1 then
																			anvilHologram = functional3:FindFirstChild("AnvilHologram")
																			if not anvilHologram then
																				continue
																			end
																		end
																	end
																	break
																end
															end
														end
													end
												else
													exitTo2 = nil

													while true do
														task.wait(0.5)
														functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

														if functional3 then
															exitTo2 = 1
														else
															functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

															if functional4 then
																anvilHologram = functional4:FindFirstChild("AnvilHologram")
																if not anvilHologram then
																	continue
																end
															else
																continue
															end
														end
														break
													end

													if exitTo2 == 1 then
														anvilHologram = functional3:FindFirstChild("AnvilHologram")

														if not anvilHologram then
															while true do
																functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																if functional4 then
																	anvilHologram = functional4:FindFirstChild("AnvilHologram")

																	if not anvilHologram then
																		exitTo2 = nil

																		while true do
																			task.wait(0.5)
																			functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																			if functional3 then
																				exitTo2 = 1
																			else
																				functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																				if functional4 then
																					anvilHologram = functional4:FindFirstChild("AnvilHologram")
																					if not anvilHologram then
																						continue
																					end
																				else
																					continue
																				end
																			end
																			break
																		end

																		if exitTo2 == 1 then
																			anvilHologram = functional3:FindFirstChild("AnvilHologram")
																			if not anvilHologram then
																				continue
																			end
																		end
																	end
																else
																	exitTo2 = nil

																	while true do
																		task.wait(0.5)
																		functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

																		if functional3 then
																			exitTo2 = 1
																		else
																			functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																			if functional4 then
																				anvilHologram = functional4:FindFirstChild("AnvilHologram")
																				if not anvilHologram then
																					continue
																				end
																			else
																				continue
																			end
																		end
																		break
																	end

																	if exitTo2 == 1 then
																		anvilHologram = functional3:FindFirstChild("AnvilHologram")
																		if not anvilHologram then
																			continue
																		end
																	end
																end
																break
															end
														end
													end
												end
											end
										end
									end
								else
									warn("Không tìm thấy AnvilHologram ở cả hai khu vực, đợi hoặc kiểm tra map...")
									exitTo2 = nil

									while true do
										task.wait(0.5)
										functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

										if functional3 then
											exitTo2 = 1
										else
											functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

											if functional4 then
												anvilHologram = functional4:FindFirstChild("AnvilHologram")
												if not anvilHologram then
													continue
												end
											else
												continue
											end
										end
										break
									end

									if exitTo2 == 1 then
										anvilHologram = functional3:FindFirstChild("AnvilHologram")

										if not anvilHologram then
											while true do
												functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

												if functional4 then
													anvilHologram = functional4:FindFirstChild("AnvilHologram")

													if not anvilHologram then
														exitTo2 = nil

														while true do
															task.wait(0.5)
															functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

															if functional3 then
																exitTo2 = 1
															else
																functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

																if functional4 then
																	anvilHologram = functional4:FindFirstChild("AnvilHologram")
																	if not anvilHologram then
																		continue
																	end
																else
																	continue
																end
															end
															break
														end

														if exitTo2 == 1 then
															anvilHologram = functional3:FindFirstChild("AnvilHologram")
															if not anvilHologram then
																continue
															end
														end
													end
												else
													exitTo2 = nil

													while true do
														task.wait(0.5)
														functional3 = workspace.Map.Landmarks.ToolWorkshop_MeteorShower:FindFirstChild("Functional")

														if functional3 then
															exitTo2 = 1
														else
															functional4 = workspace.Map.Landmarks.ToolWorkshop:FindFirstChild("Functional")

															if functional4 then
																anvilHologram = functional4:FindFirstChild("AnvilHologram")
																if not anvilHologram then
																	continue
																end
															else
																continue
															end
														end
														break
													end

													if exitTo2 == 1 then
														anvilHologram = functional3:FindFirstChild("AnvilHologram")
														if not anvilHologram then
															continue
														end
													end
												end
												break
											end
										end
									end
								end
							end

							for _, v35 in ipairs(tbl7) do
								local v36 = workspace.Items:FindFirstChild(v35)

								if v36 then
									if v36:IsA("Model") then
										if v36.PrimaryPart then
											local primaryPart = v36.PrimaryPart

											local function fn20()
												sethiddenproperty(primaryPart, "NetworkOwnershipRule", Enum.NetworkOwnership.Manual)
											end

											pcall(fn20)
											getgenv().Network = getgenv().Network or { BaseParts = {}, Velocity = Vector3.new(14, 14, 14) }

											if not table.find(getgenv().Network.BaseParts, primaryPart) then
												table.insert(getgenv().Network.BaseParts, primaryPart)
											end

											primaryPart.CFrame = anvilHologram.CFrame + Vector3.new(0, 20, 0)
											task.wait(0.05)
											v30.RemoteEvents.RequestStartDraggingItem:FireServer(v36)
											task.wait(0.05)
											v30.RemoteEvents.StopDraggingItem:FireServer(v36)
											local v37 = table.find(getgenv().Network.BaseParts, primaryPart)

											local v38, fn21

											if v37 then
												table.remove(getgenv().Network.BaseParts, v37)
												v38 = pcall

												fn21 = function()
													local v39 = sethiddenproperty
													local networkOwnership = Enum.NetworkOwnership

													v39(primaryPart, "NetworkOwnershipRule", networkOwnership.Automatic)
												end
											else
												v38 = pcall

												fn21 = function()
													sethiddenproperty(primaryPart, "NetworkOwnershipRule", Enum.NetworkOwnership.Automatic)
												end
											end

											v38(fn21)
										end
									end
								end
							end
						end)
					end,
				})
			end

			do
				local Lighting = game:GetService("Lighting")

				local function fn20(arg)
					for _, descendant in ipairs(arg:GetDescendants()) do
						if descendant:IsA("Decal") or descendant:IsA("Texture") then
							descendant:Destroy()
						elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Fire") or descendant:IsA("Smoke") or descendant:IsA("Light") then
							descendant.Enabled = false
						elseif descendant:IsA("SurfaceGui") or descendant:IsA("BillboardGui") or descendant:IsA("SurfaceLight") then
							descendant:Destroy()
						elseif descendant:IsA("MeshPart") then
							descendant.TextureID = ""
							descendant.Reflectance = 0
							descendant.Material = Enum.Material.Plastic
							descendant.Color = Color3.new(0.49803922, 0.49803922, 0.49803922)
						else
							if not descendant:IsA("UnionOperation") then
								if not descendant:IsA("Part") then
									continue
								end
							end

							descendant.Material = Enum.Material.Plastic
							descendant.Color = Color3.new(0.49803922, 0.49803922, 0.49803922)
							descendant.Reflectance = 0
						end
					end
				end

				v19:Toggle({
					Title = "Ultra Clean Mode",
					Desc = "Removes textures, particles, shadows, terrain, and accessories to boost FPS.",
					Default = false,
					Callback = function(ultraClean)
						_G.UltraClean = ultraClean

						if ultraClean then
							task.spawn(function()
								while _G.UltraClean do
									pcall(function()
										Lighting.GlobalShadows = false
										Lighting.FogEnd = 9e9
										Lighting.Brightness = 1
										Lighting.OutdoorAmbient = Color3.new(0.49803922, 0.49803922, 0.49803922)
										Lighting.Ambient = Color3.new(0.49803922, 0.49803922, 0.49803922)
										local terrain = v23:FindFirstChildOfClass("Terrain")

										if terrain then
											terrain:Clear()
											terrain.WaterWaveSize = 0
											terrain.WaterWaveSpeed = 0
											terrain.WaterReflectance = 0
											terrain.WaterTransparency = 1
										end

										fn20(v23)
										local v34, v35, v36 = ipairs(Players:GetPlayers())

										local i_1 = geniter({}, v34, v35, v36)

										for _, v37 in v34, v35, v36 do
											local exitTo = nil

											while true do
												local character = v37.Character

												if character then
													for _, child in ipairs(character:GetChildren()) do
														if child:IsA("Accessory") or child:IsA("Hat") or child:IsA("CharacterMesh") then
															child:Destroy()
														elseif child:IsA("MeshPart") then
															if child.Name ~= "HumanoidRootPart" then
																child:Destroy()
															end
														end
													end

													fn20(character)
													local v38 = table.pack(i_1())
													if v38[1] then
														v37 = v38[3]
														continue
													end
												else
													exitTo = 1
												end
												break
											end

											if exitTo == 1 then
												continue
											end
											break
										end
									end)

									task.wait(15)
								end
							end)

							return
						end
					end,
				})

				local v34 = nil

				v19:Toggle({
					Title = "Full Bright",
					Type = "Toggle",
					Default = false,
					Callback = function(fullBrightEnabled)
						_G.FullBrightEnabled = fullBrightEnabled

						if _G.FullBrightEnabled then
							if not v34 then
								local colorCorrection = Lighting:FindFirstChild("ColorCorrection") or Lighting:FindFirstChildOfClass("ColorCorrectionEffect")

								local tbl7 = {
									Ambient = Lighting.Ambient,
									OutdoorAmbient = Lighting.OutdoorAmbient,
									Brightness = Lighting.Brightness,
									ClockTime = Lighting.ClockTime,
									FogStart = Lighting.FogStart,
									FogEnd = Lighting.FogEnd,
									GlobalShadows = Lighting.GlobalShadows,
									ColorCorrection = colorCorrection,
								}

								local enabled

								if colorCorrection then
									enabled = colorCorrection.Enabled or false
								else
									enabled = false
								end

								tbl7.ColorCorrectionEnabled = enabled
								v34 = tbl7
							end

							while _G.FullBrightEnabled do
								if Lighting.Ambient ~= Color3.new(1, 1, 1) then
									Lighting.Ambient = Color3.new(1, 1, 1)
								end

								if Lighting.OutdoorAmbient ~= Color3.new(1, 1, 1) then
									Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
								end

								if Lighting.Brightness ~= 1 then
									Lighting.Brightness = 1
								end

								if Lighting.ClockTime ~= 14 then
									Lighting.ClockTime = 14
								end

								if Lighting.FogEnd ~= 100000 then
									Lighting.FogEnd = 100000
								end

								if v34.ColorCorrection then
									if v34.ColorCorrection.Parent then
										if v34.ColorCorrection.Enabled then
											v34.ColorCorrection.Enabled = false
										end
									end
								end

								task.wait(0.5)
							end

							return
						end

						if v34 then
							Lighting.Ambient = v34.Ambient
							Lighting.OutdoorAmbient = v34.OutdoorAmbient
							Lighting.Brightness = v34.Brightness
							Lighting.ClockTime = v34.ClockTime
							Lighting.FogStart = v34.FogStart
							Lighting.FogEnd = v34.FogEnd
							Lighting.GlobalShadows = v34.GlobalShadows

							if v34.ColorCorrection then
								if v34.ColorCorrection.Parent then
									v34.ColorCorrection.Enabled = v34.ColorCorrectionEnabled
								end
							end

							v34 = nil
							return
						end
					end,
				})
			end

			v19:Toggle({
				Title = "No Fog",
				Type = "Toggle",
				Default = false,
				Callback = function(noFog)
					_G.NoFog = noFog

					while _G.NoFog do
						local v34 = pairs
						local children

						if workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Boundaries") then
							children = workspace.Map.Boundaries:GetChildren() or {}
						else
							children = {}
						end

						for _, child in v34(children) do
							if not child:IsA("Model") then
								child:Destroy()
							end
						end

						task.wait(1)
					end
				end,
			})

			local v34 = _G
			v34.AntiVoid = false
			v34.AntiVoidY = -150

			do
				local connection2 = nil

				fn11 = function()
					if connection2 then
						connection2:Disconnect()
						connection2 = nil
						return
					end
				end

				local function fn20()
					fn11()

					connection2 = RunService.Heartbeat:Connect(function()
						if _G.AntiVoid then
							local character = localPlayer.Character

							if character then
								local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

								if humanoidRootPart then
									if humanoidRootPart.Position.Y <= _G.AntiVoidY then
										humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position.X, 5, humanoidRootPart.Position.Z)
										return
									end
								end
							end

							return
						end

						fn11()
					end)
				end

				v19:Toggle({
					Title = "Anti Void",
					Type = "Toggle",
					Default = false,
					Callback = function(antiVoid)
						_G.AntiVoid = antiVoid

						if antiVoid then
							fn20()
							local antiVoidY = tonumber(game:GetService("Players").LocalPlayer:PromptInput("Anti Void Y", "Nhập giá trị Y để trigger", tostring(_G.AntiVoidY)))
							if antiVoidY then
								_G.AntiVoidY = antiVoidY
								return
							end
							return
						end

						fn11()
					end,
				})
			end

			v19:Toggle({
				Title = "Instant Proximity Prompt",
				Type = "Toggle",
				Default = false,
				Callback = function(arg)
					if arg then
						if connection then
							connection:Disconnect()
							connection = nil
						end

						if fireproximityprompt then
							connection = v22.PromptButtonHoldBegan:Connect(function(prompt)
								fireproximityprompt(prompt)
							end)

							return
						end
					elseif connection then
						connection:Disconnect()
						connection = nil
						return
					end
				end,
			})

			_G.UnlockFullMap = false
			genv = getgenv()
			genv.__FN99MapStreamRunId = genv.__FN99MapStreamRunId or 0

			tbl = { ReadRadius = function(arg, arg2)
					local ok, result = pcall(function()
						return gethiddenproperty(workspace, arg)
					end)

					if ok then
						local num = tonumber(result)
						if num then
							return num
						end
					end

					return arg2
				end }

			local StreamingMinRadius

			if genv.__FN99OriginalStreamingTargetRadius ~= nil then
				if genv.__FN99OriginalStreamingMinRadius ~= nil then
					if genv.__FN99OriginalStreamingEnabled == nil then
						genv.__FN99OriginalStreamingEnabled = true
					end

					if genv.__FN99OriginalStreamOutBehavior == nil then
						genv.__FN99OriginalStreamOutBehavior = Enum.StreamOutBehavior.Opportunistic
					end
					if genv.__FN99OriginalStreamingIntegrityMode == nil then
						genv.__FN99OriginalStreamingIntegrityMode = Enum.StreamingIntegrityMode.PauseOutsideLoadedArea
					end

					tbl.SetRadii = fn_shared_1

					tbl.SetEnabled = function(arg)
						if type(sethiddenproperty) ~= "function" then
							return false
						end

						return pcall(function()
							sethiddenproperty(workspace, "StreamingEnabled", arg)
						end)
					end

					tbl.SetPolicy = function(arg, arg2)
						local ok = pcall(function()
							sethiddenproperty(workspace, "StreamOutBehavior", arg)
						end)

						local ok2 = pcall(function()
							sethiddenproperty(workspace, "StreamingIntegrityMode", arg2)
						end)

						if ok then
							return ok2
						end
						return ok
					end

					local function countItems()
						local items4 = workspace:FindFirstChild("Items")

						if items4 then
							local n16 = 0
							local exitTo3 = nil
							local isModel

							for _, child in ipairs(items4:GetChildren()) do
								isModel = child:IsA("Model")

								if isModel then
									isModel = child.PrimaryPart

									if isModel or child:FindFirstChildWhichIsA("BasePart", true) or child:IsA("BasePart") then
										n16 += 1
									end
								else
									exitTo3 = 1
									break
								end
							end

							if exitTo3 == 1 then
								while true do
									if s3:IsA("BasePart") then
										n16 += 1
									end
									local exitTo = nil

									for _, child in ipairs(items4:GetChildren()) do
										isModel = child:IsA("Model")

										if isModel then
											isModel = child.PrimaryPart

											if isModel or child:FindFirstChildWhichIsA("BasePart", true) or child:IsA("BasePart") then
												n16 += 1
											end
										else
											exitTo = 1
											break
										end
									end

									if exitTo == 1 then
										continue
									end
									break
								end
							end

							return n16
						end

						return 0
					end

					tbl.CountItems = countItems

					tbl.StopPinning = function()
						local v35 = ipairs
						local fN99MapPinConnections = genv.__FN99MapPinConnections or {}

						for _, fN99MapPinConnection in v35(fN99MapPinConnections) do
							pcall(function()
								fN99MapPinConnection:Disconnect()
							end)
						end

						genv.__FN99MapPinConnections = {}
					end

					tbl.StartPinning = function()
						tbl.StopPinning()
						local fN99MapPinConnections = {}
						genv.__FN99MapPinConnections = fN99MapPinConnections

						local function fn20(descendant)
							if descendant:IsA("Model") then
								pcall(function()
									descendant.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
								end)

								return
							end
						end

						local v35 = workspace
						local v36 = workspace
						local findFirstChild = v36.FindFirstChild
						local v37, v38, v39 = ipairs({ workspace:FindFirstChild("Map"), v35:FindFirstChild("Structures"), findFirstChild(v36, "Items") })

						local i_1 = geniter({}, v37, v38, v39)

						for _, v40 in v37, v38, v39 do
							local exitTo = nil

							while true do
								if v40 then
									fN99MapPinConnections[#fN99MapPinConnections + 1] = v40.DescendantAdded:Connect(fn20)
									local n16 = 0

									for _, descendant in ipairs(v40:GetDescendants()) do
										fn20(descendant)
										n16 += 1

										if n16 % 1000 == 0 then
											task.wait()
										end
									end

									local v41 = table.pack(i_1())
									if v41[1] then
										v40 = v41[3]
										continue
									end
								else
									exitTo = 1
								end
								break
							end

							if exitTo == 1 then
								continue
							end
							break
						end
					end

					tbl.RevealMap = fn_shared_2
					v21 = nil
					v20 = v19
					toggle = v19.Toggle
					tbl2 = { Title = "Expand Map", Default = false }

					callback = function(arg)
						local v35 = arg
						genv.__FN99MapStreamRunId = genv.__FN99MapStreamRunId + 1
						local fN99MapStreamRunId = genv.__FN99MapStreamRunId
						_G.UnlockFullMap = v35

						if v35 then
							if workspace:GetAttribute("MapRange") ~= 1400 then
								fn4("Request Campfire Lv5!", "Reach Campfire Lv 5 Before Run Script", "triangle-alert", 4)
								_G.UnlockFullMap = false
								tbl.StopPinning()
								tbl.SetEnabled(genv.__FN99OriginalStreamingEnabled)
								tbl.SetPolicy(genv.__FN99OriginalStreamOutBehavior, genv.__FN99OriginalStreamingIntegrityMode)
								return
							end

							fn4("Expand Map", "Loading every real map zone...", "map", 3)
							tbl.SetEnabled(true)
							tbl.SetPolicy(Enum.StreamOutBehavior.LowMemory, Enum.StreamingIntegrityMode.Disabled)
							tbl.SetRadii(4096, 4096)

							local function fn20()
								local flag5 = false

								local function fn21()
									tbl.RevealMap()
									flag5 = true
								end

								task.spawn(fn21)
								local position

								if workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Campground") then
									local mainFire = workspace.Map.Campground:FindFirstChild("MainFire")

									if mainFire then
										position = mainFire:GetPivot().Position or Vector3.zero
									else
										position = Vector3.zero
									end
								else
									position = Vector3.zero
								end

								local localPlayer3 = game:GetService("Players").LocalPlayer
								local character = localPlayer3.Character or localPlayer3.CharacterAdded:Wait()
								local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
								local cFrame = humanoidRootPart.CFrame
								local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
								local assemblyAngularVelocity = humanoidRootPart.AssemblyAngularVelocity
								tbl.StartPinning()
								local tbl7 = { Vector3.new(position.X, 85, position.Z) }

								local v36, v37, v38 = ipairs({ { Radius = 450, Steps = 6 }, { Radius = 900, Steps = 12 }, { Radius = 1350, Steps = 18 } })

								local i_1 = geniter({}, v36, v37, v38)
								local s_2, F_2, i_2, F_1, s_1, m_2

								for _, v39 in v36, v37, v38 do
									s_2 = 1
									F_2 = v39.Steps - 1 + 0
									i_2 = 0 - s_2
									i_2 += s_2

									if i_2 <= F_2 then
										local v40 = i_2

										while true do
											local n23 = 6.2831853071795862 * v40 / v39.Steps
											local n24 = #tbl7 + 1
											local radius = v39.Radius
											local z = position.Z
											local radius2 = v39.Radius
											tbl7[n24] = Vector3.new(position.X + math.cos(n23) * radius, 85, z + math.sin(n23) * radius2)
											i_2 += s_2

											if i_2 <= F_2 then
												v40 = i_2
											else
												break
											end
										end
									end

									i_2 = i_1
									F_2 = F_1
									s_2 = s_1
								end

								local i_0
								i_1 = i_0
								local F_0
								F_1 = F_0
								local s_0
								s_1 = s_0

								local n23 = 0
								local v39, v40, v41 = ipairs(tbl7)
								local n24 = 0

								i_1 = geniter({}, v39, v40, v41)
								local t81_205_d1_1 = table.pack(i_1())

								if t81_205_d1_1[1] then
									local v42 = t81_205_d1_1[3]

									if _G.UnlockFullMap then
										if genv.__FN99MapStreamRunId == fN99MapStreamRunId then
											humanoidRootPart.CFrame = CFrame.new(v42)
											humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
											humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
											n24 += 1
											local v43 = v42
											n23 += 1
											local spawn_ = task.spawn

											local function fn22()
												pcall(function()
													localPlayer3:RequestStreamAroundAsync(v43, 3)
												end)

												n23 -= 1
											end

											local v44

											while true do
												spawn_(fn22)
												local exitTo = nil

												while true do
													task.wait(0.28)
													local v45 = table.pack(i_1())

													if v45[1] then
														v44 = v45[3]

														if _G.UnlockFullMap then
															if genv.__FN99MapStreamRunId == fN99MapStreamRunId then
																humanoidRootPart.CFrame = CFrame.new(v44)
																humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
																humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
																n24 += 1

																if n23 < 4 then
																	exitTo = 1
																	break
																else
																	continue
																end
															end
														end
													end
													break
												end

												if exitTo == 1 then
													local v45 = v44
													n23 += 1
													spawn_ = task.spawn

													fn22 = function()
														pcall(function()
															localPlayer3:RequestStreamAroundAsync(v45, 3)
														end)

														n23 -= 1
													end

													continue
												end

												break
											end
										end
									end
								end

								i_1 = i_0
								F_1 = F_0
								s_1 = s_0

								humanoidRootPart.CFrame = cFrame
								humanoidRootPart.AssemblyLinearVelocity = assemblyLinearVelocity
								humanoidRootPart.AssemblyAngularVelocity = assemblyAngularVelocity
								local n25 = os.clock() + 4

								if n23 > 0 then
									while os.clock() < n25 do
										task.wait()
										if n23 > 0 then
											continue
										end
										break
									end
								end

								tbl.SetEnabled(true)
								tbl.SetPolicy(Enum.StreamOutBehavior.LowMemory, Enum.StreamingIntegrityMode.Disabled)
								tbl.SetRadii(4096, 4096)
								local raycastParams = RaycastParams.new()
								raycastParams.FilterType = Enum.RaycastFilterType.Exclude

								raycastParams.FilterDescendantsInstances = {
									workspace:FindFirstChild("Characters"),
									workspace:FindFirstChild("Items"),
									workspace:FindFirstChild("Structures"),
									character,
								}

								raycastParams.IgnoreWater = false

								local function fn22()
									local tbl8 = {}
									local s_1 = 120
									local F_1 = 1200
									local i_1 = -1200 - s_1
									i_1 += s_1
									local v43 = i_1

									while true do
										local s_2 = 120
										local F_2 = 1200
										local i_2 = -1200 - s_2

										while true do
											i_2 += s_2

											if i_2 <= F_2 then
												local v44 = i_2
												local exitTo = nil

												while true do
													if v43 * v43 + v44 * v44 <= 1440000 then
														local vector = Vector3.new(position.X + v43, 85, position.Z + v44)

														if workspace:Raycast(Vector3.new(vector.X, 300, vector.Z), Vector3.new(0, -500, 0), raycastParams) then
															exitTo = 1
															break
														else
															tbl8[#tbl8 + 1] = vector
															i_2 += s_2
															if i_2 <= F_2 then
																v44 = i_2
																continue
															end
														end
													else
														exitTo = 1
													end
													break
												end

												if exitTo == 1 then
													continue
												end
											end
											break
										end

										i_2 = i_1
										F_2 = F_1
										s_2 = s_1
										i_1 += s_1
										if i_1 <= F_1 then
											v43 = i_1
											continue
										end
										break
									end

									return 39045775, tbl8
								end

								local v43, v44 = fn22()
								local n26 = #v44

								local n28 = 0
								s_1 = 1
								F_1 = 3
								i_1 = 1 - s_1
								i_1 += s_1
								local v45, v46 = fn22()
								local v47 = v46

								if #v47 ~= 0 then
									local tbl8 = {}
									local v48, v49, v50 = ipairs(v47)

									i_2 = geniter({}, v48, v49, v50)

									for _, v51 in v48, v49, v50 do
										local exitTo3 = nil

										while true do
											local exitTo2 = nil

											for _, v52 in ipairs(tbl8) do
												if (v51 - v52).Magnitude < 260 then
													exitTo2 = 1
													break
												end
											end

											if exitTo2 == 1 then
												exitTo3 = 1
												break
											else
												tbl8[#tbl8 + 1] = v51
												local t425_632_d1_1 = table.pack(i_2())
												if t425_632_d1_1[1] then
													v51 = t425_632_d1_1[3]
													continue
												end
											end

											break
										end

										if exitTo3 == 1 then
											continue
										end
										break
									end

									i_2 = i_1
									F_2 = F_1
									s_2 = s_1
								end

								i_1 = i_0
								F_1 = F_0
								s_1 = s_0

								humanoidRootPart.CFrame = cFrame
								humanoidRootPart.AssemblyLinearVelocity = assemblyLinearVelocity
								humanoidRootPart.AssemblyAngularVelocity = assemblyAngularVelocity
								task.wait(0.5)
								local v48, v49 = fn22()
								local n29 = #v49
								local v50 = tbl.CountItems()
								local now = os.clock()
								local n30 = os.clock() + 3

								while os.clock() < n30 do
									if os.clock() - now < 0.6 then
										task.wait(0.2)
										local v51 = tbl.CountItems()

										if v51 ~= v50 then
											now = os.clock()
											v50 = v51
										end

										continue
									end

									break
								end

								local n31 = os.clock() + 3

								while not flag5 do
									if os.clock() < n31 then
										task.wait()
										continue
									end
									break
								end

								if _G.UnlockFullMap then
									if genv.__FN99MapStreamRunId == fN99MapStreamRunId then
										local v51 = fn4
										local str = string.format("%d/%d zones + %d gap fixes | holes %d -> %d | %d items", n24, #tbl7, n28, n26, n29, v50)
										local str2, n32, fn23

										if n24 ~= #tbl7 then
											str2 = "triangle-alert"
										elseif n29 ~= 0 then
											str2 = "triangle-alert"
											v51("Done", str, str2, 4)

											fn23 = function()
												genv.__FN99ExpandCompleting = true

												local function fn24()
													v21:Set(false)
												end

												if pcall(fn24) then
													return
												end
												genv.__FN99ExpandCompleting = false
												_G.UnlockFullMap = false
											end

											task.defer(fn23)
											return
										else
											str2 = "check"
										end

										v51("Done", str, str2, 4)

										fn23 = function()
											genv.__FN99ExpandCompleting = true

											local function fn24()
												v21:Set(false)
											end

											if pcall(fn24) then
												return
											end
											genv.__FN99ExpandCompleting = false
											_G.UnlockFullMap = false
										end

										task.defer(fn23)
										return
									end
								end
							end

							task.spawn(fn20)
							return
						end

						if genv.__FN99ExpandCompleting then
							genv.__FN99ExpandCompleting = false
							return
						end
						tbl.StopPinning()
						tbl.SetEnabled(genv.__FN99OriginalStreamingEnabled)
						tbl.SetPolicy(genv.__FN99OriginalStreamOutBehavior, genv.__FN99OriginalStreamingIntegrityMode)
						tbl.SetRadii(genv.__FN99OriginalStreamingTargetRadius, genv.__FN99OriginalStreamingMinRadius)
					end

					state = 9
				else
					StreamingMinRadius = tbl.ReadRadius("StreamingMinRadius", 64)

					if StreamingMinRadius >= 4096 then
						StreamingMinRadius = 64
					end

					genv.__FN99OriginalStreamingMinRadius = StreamingMinRadius

					if genv.__FN99OriginalStreamingEnabled == nil then
						genv.__FN99OriginalStreamingEnabled = true
					end

					state = 7
				end
			else
				local StreamingTargetRadius = tbl.ReadRadius("StreamingTargetRadius", 1024)

				if StreamingTargetRadius >= 4096 then
					StreamingTargetRadius = 1024
				end
				genv.__FN99OriginalStreamingTargetRadius = StreamingTargetRadius

				if genv.__FN99OriginalStreamingMinRadius ~= nil then
					if genv.__FN99OriginalStreamingEnabled == nil then
						genv.__FN99OriginalStreamingEnabled = true
					end
					if genv.__FN99OriginalStreamOutBehavior == nil then
						genv.__FN99OriginalStreamOutBehavior = Enum.StreamOutBehavior.Opportunistic
					end
					if genv.__FN99OriginalStreamingIntegrityMode == nil then
						genv.__FN99OriginalStreamingIntegrityMode = Enum.StreamingIntegrityMode.PauseOutsideLoadedArea
					end

					state = 8
				else
					StreamingMinRadius = tbl.ReadRadius("StreamingMinRadius", 64)

					if StreamingMinRadius >= 4096 then
						StreamingMinRadius = 64
					end

					genv.__FN99OriginalStreamingMinRadius = StreamingMinRadius

					if genv.__FN99OriginalStreamingEnabled == nil then
						genv.__FN99OriginalStreamingEnabled = true
					end

					state = 7
				end
			end
		elseif state == 7 then
			if genv.__FN99OriginalStreamOutBehavior == nil then
				genv.__FN99OriginalStreamOutBehavior = Enum.StreamOutBehavior.Opportunistic
			end

			if genv.__FN99OriginalStreamingIntegrityMode == nil then
				genv.__FN99OriginalStreamingIntegrityMode = Enum.StreamingIntegrityMode.PauseOutsideLoadedArea
			end

			tbl.SetRadii = fn_shared_1

			tbl.SetEnabled = function(arg)
				if type(sethiddenproperty) ~= "function" then
					return false
				end

				return pcall(function()
					sethiddenproperty(workspace, "StreamingEnabled", arg)
				end)
			end

			tbl.SetPolicy = function(arg, arg2)
				local ok = pcall(function()
					sethiddenproperty(workspace, "StreamOutBehavior", arg)
				end)

				local ok2 = pcall(function()
					sethiddenproperty(workspace, "StreamingIntegrityMode", arg2)
				end)

				if ok then
					return ok2
				end
				return ok
			end

			local function countItems()
				local items = workspace:FindFirstChild("Items")

				if items then
					local n5 = 0
					local exitTo3 = nil
					local isModel

					for _, child in ipairs(items:GetChildren()) do
						isModel = child:IsA("Model")

						if isModel then
							isModel = child.PrimaryPart

							if isModel or child:FindFirstChildWhichIsA("BasePart", true) or child:IsA("BasePart") then
								n5 += 1
							end
						else
							exitTo3 = 1
							break
						end
					end

					if exitTo3 == 1 then
						while true do
							if s3:IsA("BasePart") then
								n5 += 1
							end
							local exitTo = nil

							for _, child in ipairs(items:GetChildren()) do
								isModel = child:IsA("Model")

								if isModel then
									isModel = child.PrimaryPart

									if isModel or child:FindFirstChildWhichIsA("BasePart", true) or child:IsA("BasePart") then
										n5 += 1
									end
								else
									exitTo = 1
									break
								end
							end

							if exitTo == 1 then
								continue
							end
							break
						end
					end

					return n5
				end

				return 0
			end

			tbl.CountItems = countItems

			tbl.StopPinning = function()
				local v22 = ipairs
				local fN99MapPinConnections = genv.__FN99MapPinConnections or {}

				for _, fN99MapPinConnection in v22(fN99MapPinConnections) do
					pcall(function()
						fN99MapPinConnection:Disconnect()
					end)
				end

				genv.__FN99MapPinConnections = {}
			end

			tbl.StartPinning = function()
				tbl.StopPinning()
				local fN99MapPinConnections = {}
				genv.__FN99MapPinConnections = fN99MapPinConnections

				local function fn12(descendant)
					if descendant:IsA("Model") then
						pcall(function()
							descendant.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
						end)

						return
					end
				end

				local v22 = workspace
				local v23 = workspace
				local findFirstChild = v23.FindFirstChild
				local v24, v25, v26 = ipairs({ workspace:FindFirstChild("Map"), v22:FindFirstChild("Structures"), findFirstChild(v23, "Items") })

				local i_1 = geniter({}, v24, v25, v26)

				for _, v27 in v24, v25, v26 do
					local exitTo = nil

					while true do
						if v27 then
							fN99MapPinConnections[#fN99MapPinConnections + 1] = v27.DescendantAdded:Connect(fn12)
							local n5 = 0

							for _, descendant in ipairs(v27:GetDescendants()) do
								fn12(descendant)
								n5 += 1

								if n5 % 1000 == 0 then
									task.wait()
								end
							end

							local v28 = table.pack(i_1())
							if v28[1] then
								v27 = v28[3]
								continue
							end
						else
							exitTo = 1
						end
						break
					end

					if exitTo == 1 then
						continue
					end
					break
				end
			end

			tbl.RevealMap = fn_shared_2
			v21 = nil
			v20 = v19
			toggle = v19.Toggle
			tbl2 = { Title = "Expand Map", Default = false }

			callback = function(arg)
				local v22 = arg
				genv.__FN99MapStreamRunId = genv.__FN99MapStreamRunId + 1
				local fN99MapStreamRunId = genv.__FN99MapStreamRunId
				_G.UnlockFullMap = v22

				if v22 then
					if workspace:GetAttribute("MapRange") ~= 1400 then
						fn4("Request Campfire Lv5!", "Reach Campfire Lv 5 Before Run Script", "triangle-alert", 4)
						_G.UnlockFullMap = false
						tbl.StopPinning()
						tbl.SetEnabled(genv.__FN99OriginalStreamingEnabled)
						tbl.SetPolicy(genv.__FN99OriginalStreamOutBehavior, genv.__FN99OriginalStreamingIntegrityMode)
						return
					end

					fn4("Expand Map", "Loading every real map zone...", "map", 3)
					tbl.SetEnabled(true)
					tbl.SetPolicy(Enum.StreamOutBehavior.LowMemory, Enum.StreamingIntegrityMode.Disabled)
					tbl.SetRadii(4096, 4096)

					local function fn12()
						local flag5 = false

						local function fn13()
							tbl.RevealMap()
							flag5 = true
						end

						task.spawn(fn13)
						local position

						if workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Campground") then
							local mainFire = workspace.Map.Campground:FindFirstChild("MainFire")

							if mainFire then
								position = mainFire:GetPivot().Position or Vector3.zero
							else
								position = Vector3.zero
							end
						else
							position = Vector3.zero
						end

						local localPlayer2 = game:GetService("Players").LocalPlayer
						local character = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
						local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
						local cFrame = humanoidRootPart.CFrame
						local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
						local assemblyAngularVelocity = humanoidRootPart.AssemblyAngularVelocity
						tbl.StartPinning()
						local tbl3 = { Vector3.new(position.X, 85, position.Z) }

						local v23, v24, v25 = ipairs({ { Radius = 450, Steps = 6 }, { Radius = 900, Steps = 12 }, { Radius = 1350, Steps = 18 } })

						local i_1 = geniter({}, v23, v24, v25)
						local s_2, F_2, i_2, F_1, s_1, m_2

						for _, v26 in v23, v24, v25 do
							s_2 = 1
							F_2 = v26.Steps - 1 + 0
							i_2 = 0 - s_2
							i_2 += s_2

							if i_2 <= F_2 then
								local v27 = i_2

								while true do
									local n12 = 6.2831853071795862 * v27 / v26.Steps
									local n13 = #tbl3 + 1
									local radius = v26.Radius
									local z = position.Z
									local radius2 = v26.Radius
									tbl3[n13] = Vector3.new(position.X + math.cos(n12) * radius, 85, z + math.sin(n12) * radius2)
									i_2 += s_2

									if i_2 <= F_2 then
										v27 = i_2
									else
										break
									end
								end
							end

							i_2 = i_1
							F_2 = F_1
							s_2 = s_1
						end

						local i_0
						i_1 = i_0
						local F_0
						F_1 = F_0
						local s_0
						s_1 = s_0

						local n12 = 0
						local v26, v27, v28 = ipairs(tbl3)
						local n13 = 0

						i_1 = geniter({}, v26, v27, v28)
						local t81_205_d1_1 = table.pack(i_1())

						if t81_205_d1_1[1] then
							local v29 = t81_205_d1_1[3]

							if _G.UnlockFullMap then
								if genv.__FN99MapStreamRunId == fN99MapStreamRunId then
									humanoidRootPart.CFrame = CFrame.new(v29)
									humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
									humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
									n13 += 1
									local v30 = v29
									n12 += 1
									local spawn_ = task.spawn

									local function fn14()
										pcall(function()
											localPlayer2:RequestStreamAroundAsync(v30, 3)
										end)

										n12 -= 1
									end

									local v31

									while true do
										spawn_(fn14)
										local exitTo = nil

										while true do
											task.wait(0.28)
											local v32 = table.pack(i_1())

											if v32[1] then
												v31 = v32[3]

												if _G.UnlockFullMap then
													if genv.__FN99MapStreamRunId == fN99MapStreamRunId then
														humanoidRootPart.CFrame = CFrame.new(v31)
														humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
														humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
														n13 += 1

														if n12 < 4 then
															exitTo = 1
															break
														else
															continue
														end
													end
												end
											end
											break
										end

										if exitTo == 1 then
											local v32 = v31
											n12 += 1
											spawn_ = task.spawn

											fn14 = function()
												pcall(function()
													localPlayer2:RequestStreamAroundAsync(v32, 3)
												end)

												n12 -= 1
											end

											continue
										end

										break
									end
								end
							end
						end

						i_1 = i_0
						F_1 = F_0
						s_1 = s_0

						humanoidRootPart.CFrame = cFrame
						humanoidRootPart.AssemblyLinearVelocity = assemblyLinearVelocity
						humanoidRootPart.AssemblyAngularVelocity = assemblyAngularVelocity
						local n14 = os.clock() + 4

						if n12 > 0 then
							while os.clock() < n14 do
								task.wait()
								if n12 > 0 then
									continue
								end
								break
							end
						end

						tbl.SetEnabled(true)
						tbl.SetPolicy(Enum.StreamOutBehavior.LowMemory, Enum.StreamingIntegrityMode.Disabled)
						tbl.SetRadii(4096, 4096)
						local raycastParams = RaycastParams.new()
						raycastParams.FilterType = Enum.RaycastFilterType.Exclude

						raycastParams.FilterDescendantsInstances = {
							workspace:FindFirstChild("Characters"),
							workspace:FindFirstChild("Items"),
							workspace:FindFirstChild("Structures"),
							character,
						}

						raycastParams.IgnoreWater = false

						local function fn14()
							local tbl4 = {}
							local s_1 = 120
							local F_1 = 1200
							local i_1 = -1200 - s_1
							i_1 += s_1
							local v30 = i_1

							while true do
								local s_2 = 120
								local F_2 = 1200
								local i_2 = -1200 - s_2

								while true do
									i_2 += s_2

									if i_2 <= F_2 then
										local v31 = i_2
										local exitTo = nil

										while true do
											if v30 * v30 + v31 * v31 <= 1440000 then
												local vector = Vector3.new(position.X + v30, 85, position.Z + v31)

												if workspace:Raycast(Vector3.new(vector.X, 300, vector.Z), Vector3.new(0, -500, 0), raycastParams) then
													exitTo = 1
													break
												else
													tbl4[#tbl4 + 1] = vector
													i_2 += s_2
													if i_2 <= F_2 then
														v31 = i_2
														continue
													end
												end
											else
												exitTo = 1
											end
											break
										end

										if exitTo == 1 then
											continue
										end
									end
									break
								end

								i_2 = i_1
								F_2 = F_1
								s_2 = s_1
								i_1 += s_1
								if i_1 <= F_1 then
									v30 = i_1
									continue
								end
								break
							end

							return 39045775, tbl4
						end

						local v30, v31 = fn14()
						local n15 = #v31

						local n17 = 0
						s_1 = 1
						F_1 = 3
						i_1 = 1 - s_1
						i_1 += s_1
						local v32, v33 = fn14()
						local v34 = v33

						if #v34 ~= 0 then
							local tbl4 = {}
							local v35, v36, v37 = ipairs(v34)

							i_2 = geniter({}, v35, v36, v37)

							for _, v38 in v35, v36, v37 do
								local exitTo3 = nil

								while true do
									local exitTo2 = nil

									for _, v39 in ipairs(tbl4) do
										if (v38 - v39).Magnitude < 260 then
											exitTo2 = 1
											break
										end
									end

									if exitTo2 == 1 then
										exitTo3 = 1
										break
									else
										tbl4[#tbl4 + 1] = v38
										local t425_632_d1_1 = table.pack(i_2())
										if t425_632_d1_1[1] then
											v38 = t425_632_d1_1[3]
											continue
										end
									end

									break
								end

								if exitTo3 == 1 then
									continue
								end
								break
							end

							i_2 = i_1
							F_2 = F_1
							s_2 = s_1
						end

						i_1 = i_0
						F_1 = F_0
						s_1 = s_0

						humanoidRootPart.CFrame = cFrame
						humanoidRootPart.AssemblyLinearVelocity = assemblyLinearVelocity
						humanoidRootPart.AssemblyAngularVelocity = assemblyAngularVelocity
						task.wait(0.5)
						local v35, v36 = fn14()
						local n18 = #v36
						local v37 = tbl.CountItems()
						local now = os.clock()
						local n19 = os.clock() + 3

						while os.clock() < n19 do
							if os.clock() - now < 0.6 then
								task.wait(0.2)
								local v38 = tbl.CountItems()

								if v38 ~= v37 then
									now = os.clock()
									v37 = v38
								end

								continue
							end

							break
						end

						local n20 = os.clock() + 3

						while not flag5 do
							if os.clock() < n20 then
								task.wait()
								continue
							end
							break
						end

						if _G.UnlockFullMap then
							if genv.__FN99MapStreamRunId == fN99MapStreamRunId then
								local v38 = fn4
								local str = string.format("%d/%d zones + %d gap fixes | holes %d -> %d | %d items", n13, #tbl3, n17, n15, n18, v37)
								local str2, n21, fn15

								if n13 ~= #tbl3 then
									str2 = "triangle-alert"
								elseif n18 ~= 0 then
									str2 = "triangle-alert"
									v38("Done", str, str2, 4)

									fn15 = function()
										genv.__FN99ExpandCompleting = true

										local function fn16()
											v21:Set(false)
										end

										if pcall(fn16) then
											return
										end
										genv.__FN99ExpandCompleting = false
										_G.UnlockFullMap = false
									end

									task.defer(fn15)
									return
								else
									str2 = "check"
								end

								v38("Done", str, str2, 4)

								fn15 = function()
									genv.__FN99ExpandCompleting = true

									local function fn16()
										v21:Set(false)
									end

									if pcall(fn16) then
										return
									end
									genv.__FN99ExpandCompleting = false
									_G.UnlockFullMap = false
								end

								task.defer(fn15)
								return
							end
						end
					end

					task.spawn(fn12)
					return
				end

				if genv.__FN99ExpandCompleting then
					genv.__FN99ExpandCompleting = false
					return
				end
				tbl.StopPinning()
				tbl.SetEnabled(genv.__FN99OriginalStreamingEnabled)
				tbl.SetPolicy(genv.__FN99OriginalStreamOutBehavior, genv.__FN99OriginalStreamingIntegrityMode)
				tbl.SetRadii(genv.__FN99OriginalStreamingTargetRadius, genv.__FN99OriginalStreamingMinRadius)
			end

			state = 9
		elseif state == 8 then
			tbl.SetRadii = fn_shared_1

			tbl.SetEnabled = function(arg)
				if type(sethiddenproperty) ~= "function" then
					return false
				end

				return pcall(function()
					sethiddenproperty(workspace, "StreamingEnabled", arg)
				end)
			end

			tbl.SetPolicy = function(arg, arg2)
				local ok = pcall(function()
					sethiddenproperty(workspace, "StreamOutBehavior", arg)
				end)

				local ok2 = pcall(function()
					sethiddenproperty(workspace, "StreamingIntegrityMode", arg2)
				end)

				if ok then
					return ok2
				end
				return ok
			end

			local function countItems()
				local items = workspace:FindFirstChild("Items")

				if items then
					local n5 = 0
					local exitTo3 = nil
					local isModel

					for _, child in ipairs(items:GetChildren()) do
						isModel = child:IsA("Model")

						if isModel then
							isModel = child.PrimaryPart

							if isModel or child:FindFirstChildWhichIsA("BasePart", true) or child:IsA("BasePart") then
								n5 += 1
							end
						else
							exitTo3 = 1
							break
						end
					end

					if exitTo3 == 1 then
						while true do
							if s3:IsA("BasePart") then
								n5 += 1
							end
							local exitTo = nil

							for _, child in ipairs(items:GetChildren()) do
								isModel = child:IsA("Model")

								if isModel then
									isModel = child.PrimaryPart

									if isModel or child:FindFirstChildWhichIsA("BasePart", true) or child:IsA("BasePart") then
										n5 += 1
									end
								else
									exitTo = 1
									break
								end
							end

							if exitTo == 1 then
								continue
							end
							break
						end
					end

					return n5
				end

				return 0
			end

			tbl.CountItems = countItems

			tbl.StopPinning = function()
				local v22 = ipairs
				local fN99MapPinConnections = genv.__FN99MapPinConnections or {}

				for _, fN99MapPinConnection in v22(fN99MapPinConnections) do
					pcall(function()
						fN99MapPinConnection:Disconnect()
					end)
				end

				genv.__FN99MapPinConnections = {}
			end

			tbl.StartPinning = function()
				tbl.StopPinning()
				local fN99MapPinConnections = {}
				genv.__FN99MapPinConnections = fN99MapPinConnections

				local function fn12(descendant)
					if descendant:IsA("Model") then
						pcall(function()
							descendant.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
						end)

						return
					end
				end

				local v22 = workspace
				local v23 = workspace
				local findFirstChild = v23.FindFirstChild
				local v24, v25, v26 = ipairs({ workspace:FindFirstChild("Map"), v22:FindFirstChild("Structures"), findFirstChild(v23, "Items") })

				local i_1 = geniter({}, v24, v25, v26)

				for _, v27 in v24, v25, v26 do
					local exitTo = nil

					while true do
						if v27 then
							fN99MapPinConnections[#fN99MapPinConnections + 1] = v27.DescendantAdded:Connect(fn12)
							local n5 = 0

							for _, descendant in ipairs(v27:GetDescendants()) do
								fn12(descendant)
								n5 += 1

								if n5 % 1000 == 0 then
									task.wait()
								end
							end

							local v28 = table.pack(i_1())
							if v28[1] then
								v27 = v28[3]
								continue
							end
						else
							exitTo = 1
						end
						break
					end

					if exitTo == 1 then
						continue
					end
					break
				end
			end

			tbl.RevealMap = fn_shared_2
			v21 = nil
			v20 = v19
			toggle = v19.Toggle
			tbl2 = { Title = "Expand Map", Default = false }

			callback = function(arg)
				local v22 = arg
				genv.__FN99MapStreamRunId = genv.__FN99MapStreamRunId + 1
				local fN99MapStreamRunId = genv.__FN99MapStreamRunId
				_G.UnlockFullMap = v22

				if v22 then
					if workspace:GetAttribute("MapRange") ~= 1400 then
						fn4("Request Campfire Lv5!", "Reach Campfire Lv 5 Before Run Script", "triangle-alert", 4)
						_G.UnlockFullMap = false
						tbl.StopPinning()
						tbl.SetEnabled(genv.__FN99OriginalStreamingEnabled)
						tbl.SetPolicy(genv.__FN99OriginalStreamOutBehavior, genv.__FN99OriginalStreamingIntegrityMode)
						return
					end

					fn4("Expand Map", "Loading every real map zone...", "map", 3)
					tbl.SetEnabled(true)
					tbl.SetPolicy(Enum.StreamOutBehavior.LowMemory, Enum.StreamingIntegrityMode.Disabled)
					tbl.SetRadii(4096, 4096)

					local function fn12()
						local flag5 = false

						local function fn13()
							tbl.RevealMap()
							flag5 = true
						end

						task.spawn(fn13)
						local position

						if workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Campground") then
							local mainFire = workspace.Map.Campground:FindFirstChild("MainFire")

							if mainFire then
								position = mainFire:GetPivot().Position or Vector3.zero
							else
								position = Vector3.zero
							end
						else
							position = Vector3.zero
						end

						local localPlayer2 = game:GetService("Players").LocalPlayer
						local character = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
						local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
						local cFrame = humanoidRootPart.CFrame
						local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
						local assemblyAngularVelocity = humanoidRootPart.AssemblyAngularVelocity
						tbl.StartPinning()
						local tbl3 = { Vector3.new(position.X, 85, position.Z) }

						local v23, v24, v25 = ipairs({ { Radius = 450, Steps = 6 }, { Radius = 900, Steps = 12 }, { Radius = 1350, Steps = 18 } })

						local i_1 = geniter({}, v23, v24, v25)
						local s_2, F_2, i_2, F_1, s_1, m_2

						for _, v26 in v23, v24, v25 do
							s_2 = 1
							F_2 = v26.Steps - 1 + 0
							i_2 = 0 - s_2
							i_2 += s_2

							if i_2 <= F_2 then
								local v27 = i_2

								while true do
									local n12 = 6.2831853071795862 * v27 / v26.Steps
									local n13 = #tbl3 + 1
									local radius = v26.Radius
									local z = position.Z
									local radius2 = v26.Radius
									tbl3[n13] = Vector3.new(position.X + math.cos(n12) * radius, 85, z + math.sin(n12) * radius2)
									i_2 += s_2

									if i_2 <= F_2 then
										v27 = i_2
									else
										break
									end
								end
							end

							i_2 = i_1
							F_2 = F_1
							s_2 = s_1
						end

						local i_0
						i_1 = i_0
						local F_0
						F_1 = F_0
						local s_0
						s_1 = s_0

						local n12 = 0
						local v26, v27, v28 = ipairs(tbl3)
						local n13 = 0

						i_1 = geniter({}, v26, v27, v28)
						local t81_205_d1_1 = table.pack(i_1())

						if t81_205_d1_1[1] then
							local v29 = t81_205_d1_1[3]

							if _G.UnlockFullMap then
								if genv.__FN99MapStreamRunId == fN99MapStreamRunId then
									humanoidRootPart.CFrame = CFrame.new(v29)
									humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
									humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
									n13 += 1
									local v30 = v29
									n12 += 1
									local spawn_ = task.spawn

									local function fn14()
										pcall(function()
											localPlayer2:RequestStreamAroundAsync(v30, 3)
										end)

										n12 -= 1
									end

									local v31

									while true do
										spawn_(fn14)
										local exitTo = nil

										while true do
											task.wait(0.28)
											local v32 = table.pack(i_1())

											if v32[1] then
												v31 = v32[3]

												if _G.UnlockFullMap then
													if genv.__FN99MapStreamRunId == fN99MapStreamRunId then
														humanoidRootPart.CFrame = CFrame.new(v31)
														humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
														humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
														n13 += 1

														if n12 < 4 then
															exitTo = 1
															break
														else
															continue
														end
													end
												end
											end
											break
										end

										if exitTo == 1 then
											local v32 = v31
											n12 += 1
											spawn_ = task.spawn

											fn14 = function()
												pcall(function()
													localPlayer2:RequestStreamAroundAsync(v32, 3)
												end)

												n12 -= 1
											end

											continue
										end

										break
									end
								end
							end
						end

						i_1 = i_0
						F_1 = F_0
						s_1 = s_0

						humanoidRootPart.CFrame = cFrame
						humanoidRootPart.AssemblyLinearVelocity = assemblyLinearVelocity
						humanoidRootPart.AssemblyAngularVelocity = assemblyAngularVelocity
						local n14 = os.clock() + 4

						if n12 > 0 then
							while os.clock() < n14 do
								task.wait()
								if n12 > 0 then
									continue
								end
								break
							end
						end

						tbl.SetEnabled(true)
						tbl.SetPolicy(Enum.StreamOutBehavior.LowMemory, Enum.StreamingIntegrityMode.Disabled)
						tbl.SetRadii(4096, 4096)
						local raycastParams = RaycastParams.new()
						raycastParams.FilterType = Enum.RaycastFilterType.Exclude

						raycastParams.FilterDescendantsInstances = {
							workspace:FindFirstChild("Characters"),
							workspace:FindFirstChild("Items"),
							workspace:FindFirstChild("Structures"),
							character,
						}

						raycastParams.IgnoreWater = false

						local function fn14()
							local tbl4 = {}
							local s_1 = 120
							local F_1 = 1200
							local i_1 = -1200 - s_1
							i_1 += s_1
							local v30 = i_1

							while true do
								local s_2 = 120
								local F_2 = 1200
								local i_2 = -1200 - s_2

								while true do
									i_2 += s_2

									if i_2 <= F_2 then
										local v31 = i_2
										local exitTo = nil

										while true do
											if v30 * v30 + v31 * v31 <= 1440000 then
												local vector = Vector3.new(position.X + v30, 85, position.Z + v31)

												if workspace:Raycast(Vector3.new(vector.X, 300, vector.Z), Vector3.new(0, -500, 0), raycastParams) then
													exitTo = 1
													break
												else
													tbl4[#tbl4 + 1] = vector
													i_2 += s_2
													if i_2 <= F_2 then
														v31 = i_2
														continue
													end
												end
											else
												exitTo = 1
											end
											break
										end

										if exitTo == 1 then
											continue
										end
									end
									break
								end

								i_2 = i_1
								F_2 = F_1
								s_2 = s_1
								i_1 += s_1
								if i_1 <= F_1 then
									v30 = i_1
									continue
								end
								break
							end

							return 39045775, tbl4
						end

						local v30, v31 = fn14()
						local n15 = #v31

						local n17 = 0
						s_1 = 1
						F_1 = 3
						i_1 = 1 - s_1
						i_1 += s_1
						local v32, v33 = fn14()
						local v34 = v33

						if #v34 ~= 0 then
							local tbl4 = {}
							local v35, v36, v37 = ipairs(v34)

							i_2 = geniter({}, v35, v36, v37)

							for _, v38 in v35, v36, v37 do
								local exitTo3 = nil

								while true do
									local exitTo2 = nil

									for _, v39 in ipairs(tbl4) do
										if (v38 - v39).Magnitude < 260 then
											exitTo2 = 1
											break
										end
									end

									if exitTo2 == 1 then
										exitTo3 = 1
										break
									else
										tbl4[#tbl4 + 1] = v38
										local t425_632_d1_1 = table.pack(i_2())
										if t425_632_d1_1[1] then
											v38 = t425_632_d1_1[3]
											continue
										end
									end

									break
								end

								if exitTo3 == 1 then
									continue
								end
								break
							end

							i_2 = i_1
							F_2 = F_1
							s_2 = s_1
						end

						i_1 = i_0
						F_1 = F_0
						s_1 = s_0

						humanoidRootPart.CFrame = cFrame
						humanoidRootPart.AssemblyLinearVelocity = assemblyLinearVelocity
						humanoidRootPart.AssemblyAngularVelocity = assemblyAngularVelocity
						task.wait(0.5)
						local v35, v36 = fn14()
						local n18 = #v36
						local v37 = tbl.CountItems()
						local now = os.clock()
						local n19 = os.clock() + 3

						while os.clock() < n19 do
							if os.clock() - now < 0.6 then
								task.wait(0.2)
								local v38 = tbl.CountItems()

								if v38 ~= v37 then
									now = os.clock()
									v37 = v38
								end

								continue
							end

							break
						end

						local n20 = os.clock() + 3

						while not flag5 do
							if os.clock() < n20 then
								task.wait()
								continue
							end
							break
						end

						if _G.UnlockFullMap then
							if genv.__FN99MapStreamRunId == fN99MapStreamRunId then
								local v38 = fn4
								local str = string.format("%d/%d zones + %d gap fixes | holes %d -> %d | %d items", n13, #tbl3, n17, n15, n18, v37)
								local str2, n21, fn15

								if n13 ~= #tbl3 then
									str2 = "triangle-alert"
								elseif n18 ~= 0 then
									str2 = "triangle-alert"
									v38("Done", str, str2, 4)

									fn15 = function()
										genv.__FN99ExpandCompleting = true

										local function fn16()
											v21:Set(false)
										end

										if pcall(fn16) then
											return
										end
										genv.__FN99ExpandCompleting = false
										_G.UnlockFullMap = false
									end

									task.defer(fn15)
									return
								else
									str2 = "check"
								end

								v38("Done", str, str2, 4)

								fn15 = function()
									genv.__FN99ExpandCompleting = true

									local function fn16()
										v21:Set(false)
									end

									if pcall(fn16) then
										return
									end
									genv.__FN99ExpandCompleting = false
									_G.UnlockFullMap = false
								end

								task.defer(fn15)
								return
							end
						end
					end

					task.spawn(fn12)
					return
				end

				if genv.__FN99ExpandCompleting then
					genv.__FN99ExpandCompleting = false
					return
				end
				tbl.StopPinning()
				tbl.SetEnabled(genv.__FN99OriginalStreamingEnabled)
				tbl.SetPolicy(genv.__FN99OriginalStreamOutBehavior, genv.__FN99OriginalStreamingIntegrityMode)
				tbl.SetRadii(genv.__FN99OriginalStreamingTargetRadius, genv.__FN99OriginalStreamingMinRadius)
			end

			state = 9
		elseif state == 9 then
			tbl2.Callback = callback
			v21 = toggle(v20, tbl2)
			local Players2 = game:GetService("Players")
			local VirtualUser = game:GetService("VirtualUser")
			local localPlayer2 = Players2.LocalPlayer
			_G.AntiAFK = false

			v19:Toggle({
				Title = "Anti AFK",
				Default = false,
				Callback = function(antiAFK)
					_G.AntiAFK = antiAFK
					local v22, idled

					if getgenv().AntiAFKConnection then
						getgenv().AntiAFKConnection:Disconnect()
						getgenv().AntiAFKConnection = nil

						if antiAFK then
							v22 = getconnections

							if v22 then
								for _, v23 in pairs(v22(localPlayer2.Idled)) do
									if v23.Disable then
										v23:Disable()
									elseif v23.Disconnect then
										v23:Disconnect()
									end
								end
							else
								v22 = get_signal_cons

								if v22 then
									for _, v23 in pairs(v22(localPlayer2.Idled)) do
										if v23.Disable then
											v23:Disable()
										elseif v23.Disconnect then
											v23:Disconnect()
										end
									end

									idled = localPlayer2.Idled

									getgenv().AntiAFKConnection = idled:Connect(function()
										if _G.AntiAFK then
											VirtualUser:CaptureController()
											VirtualUser:ClickButton2(Vector2.new())
											return
										end
									end)

									return
								end
							end

							idled = localPlayer2.Idled

							getgenv().AntiAFKConnection = idled:Connect(function()
								if _G.AntiAFK then
									VirtualUser:CaptureController()
									VirtualUser:ClickButton2(Vector2.new())
									return
								end
							end)

							return
						end
					elseif antiAFK then
						v22 = getconnections

						if v22 then
							for _, v23 in pairs(v22(localPlayer2.Idled)) do
								if v23.Disable then
									v23:Disable()
								elseif v23.Disconnect then
									v23:Disconnect()
								end
							end
						else
							v22 = get_signal_cons

							if v22 then
								for _, v23 in pairs(v22(localPlayer2.Idled)) do
									if v23.Disable then
										v23:Disable()
									elseif v23.Disconnect then
										v23:Disconnect()
									end
								end
							end
						end

						idled = localPlayer2.Idled

						getgenv().AntiAFKConnection = idled:Connect(function()
							if _G.AntiAFK then
								VirtualUser:CaptureController()
								VirtualUser:ClickButton2(Vector2.new())
								return
							end
						end)

						return
					end
				end,
			})

			local function fn12()
				local function fn13(arg2, arg3)
					local v22 = fn4
					local str, str2

					if pcall(function()
						setclipboard(arg3)
					end) then
						str = "Copied to clipboard"
						str2 = "check"
					else
						str = arg3
						str2 = "link"
					end

					v22(arg2, str, str2, 3)
				end

				local function fn14(arg2)
					local v22 = http_request
					local v23, v24, fn15, v25, v26, ok, result

					if v22 then
						v23 = v22
					else
						local v27 = request

						if not v27 then
							local request_

							if syn then
								local request_2 = syn.request

								if request_2 then
									local v28 = request_2
									v24 = pcall

									fn15 = function()
										return v28({
											Url = arg2,
											Method = "GET",
											Headers = { ["User-Agent"] = "RobloxBot/1.0", Accept = "application/json" },
										})
									end

									v25, v26 = v24(fn15)

									if v25 then
										if v26 then
											if v26.Body then
												ok, result = pcall(function()
													return HttpService:JSONDecode(v26.Body)
												end)

												if ok then
													if result then
														return result
													end
												end

												return nil
											end

											return nil
										end
									end

									return nil
								end

								local v28 = fluxus
								request_ = v28 and fluxus.request
								if request_ then
									v24 = pcall

									fn15 = function()
										return request_({
											Url = arg2,
											Method = "GET",
											Headers = { ["User-Agent"] = "RobloxBot/1.0", Accept = "application/json" },
										})
									end

									v25, v26 = v24(fn15)

									if v25 then
										if v26 then
											if v26.Body then
												ok, result = pcall(function()
													return HttpService:JSONDecode(v26.Body)
												end)

												if ok then
													if result then
														return result
													end
												end

												return nil
											end

											return nil
										end
									end
								end

								return nil
							end

							request_ = fluxus and fluxus.request
							if request_ then
								v24 = pcall

								fn15 = function()
									return request_({
										Url = arg2,
										Method = "GET",
										Headers = { ["User-Agent"] = "RobloxBot/1.0", Accept = "application/json" },
									})
								end

								v25, v26 = v24(fn15)

								if v25 then
									if v26 then
										if v26.Body then
											ok, result = pcall(function()
												return HttpService:JSONDecode(v26.Body)
											end)

											if ok then
												if result then
													return result
												end
											end

											return nil
										end

										return nil
									end
								end
							end

							return nil
						end

						v23 = v27
					end
					v24 = pcall

					fn15 = function()
						return v23({
							Url = arg2,
							Method = "GET",
							Headers = { ["User-Agent"] = "RobloxBot/1.0", Accept = "application/json" },
						})
					end

					v25, v26 = v24(fn15)

					if v25 then
						if v26 then
							if v26.Body then
								ok, result = pcall(function()
									return HttpService:JSONDecode(v26.Body)
								end)

								if ok then
									if result then
										return result
									end
								end

								return nil
							end

							return nil
						end
					end

					return nil
				end

				local function fn15(arg2)
					local str = tostring(math.max(tonumber(arg2) or 0, 0))
					local v22

					repeat
						str, v22 = str:gsub("^(%-?%d+)(%d%d%d)", "%1,%2")
					until v22 == 0

					return str
				end

				local flag5 = false
				local v22 = nil

				local function fn16(arg2)
					if flag5 then
						return
					end
					flag5 = true
					v22:SetTitle("Syncing community...")
					v22:SetDesc("Fetching live member and online counts from Discord.")
					v22:SetImage("loader-circle", 34)

					task.spawn(function()
						local v24 = fn14("https://discord.com/api/v10/invites/xander?with_counts=true&with_expiration=true")

						if v24 and v24.guild then
							local guild = v24.guild
							local str

							if guild.icon then
								str = "https://cdn.discordapp.com/icons/" .. guild.id .. "/" .. guild.icon .. ".png?size=1024"
							else
								str = "messages-square"
							end

							v22:SetTitle(guild.name or "Xander Community")
							v22:SetDesc("<font color=\"#22C55E\"><b>LIVE</b></font>  Official community server" .. "\n\n<b>" .. fn15(v24.approximate_member_count) .. "</b> members" .. "   •   <b>" .. fn15(v24.approximate_presence_count) .. "</b> online\n<font color=\"#94A3B8\">discord.gg/xander</font>")
							v22:SetImage(str, 46)

							if arg2 then
								fn4("Discord", "Community stats updated", "refresh-cw", 2)
							end
						else
							v22:SetTitle("Community unavailable")
							v22:SetDesc("Discord did not return server information.\nUse Refresh stats to try again.")
							v22:SetImage("wifi-off", 34)

							if arg2 then
								fn4("Discord", "Could not refresh server stats", "triangle-alert", 3)
							end
						end

						flag5 = false
					end)
				end

				local function fn17()
					fn13("Discord", "https://discord.gg/xander")
				end

				v22 = v14:Section({ Title = "Xander Community", Icon = "users-round", Box = true, BoxBorder = true, Opened = true }):Paragraph({
					Title = "Connecting to Discord...",
					Desc = "Preparing the Xander community card.",
					Image = "messages-square",
					ImageSize = 46,
					Buttons = {
						{ Title = "Copy invite", Icon = "copy", Variant = "Primary", Callback = fn17 },
						{
							Title = "Refresh stats",
							Icon = "refresh-cw",
							Variant = "Secondary",
							Callback = function()
								fn16(true)
							end,
						},
					},
				})

				v14:Space()

				v14:Section({ Title = "Why join Xander?", Icon = "sparkles", Box = true, Opened = true }):Paragraph({
					Title = "Survive smarter",
					Desc = [[• Get Xander updates and announcements
• Get support and report bugs
• Follow Xander in one place]],
					Image = "radio-tower",
					ImageSize = 34,
				})

				task.spawn(function()
					task.wait(3)

					pcall(function()
						fn16(false)
					end)
				end)

				v15:Section({ Title = "About Xander", Icon = "zap", Box = true, BoxBorder = true, Opened = true }):Paragraph({
					Title = "99 Nights in the Forest",
					Desc = "A clean, dark Xander interface for 99 Nights in the Forest.",
					Image = "tree-pine",
					ImageSize = 38,
				})

				v15:Space()
				v15:Section({ Title = "Credits", Icon = "badge-check", Box = true, BoxBorder = true, Opened = true }):Paragraph({ Title = "Nissqwa (@uhiez)", Desc = "Owner & Developer", Image = "user-round", ImageSize = 38 })
				v15:Space()

				local function fn18()
					fn13("Website", "https://xander.wispbyte.org")
				end

				local function fn19()
					fn13("Discord", "https://discord.gg/xander")
				end

				v15:Section({ Title = "Official Links", Icon = "globe", Box = true, BoxBorder = true, Opened = true }):Paragraph({
					Title = "Xander",
					Desc = "Website: xander.wispbyte.org\nDiscord: discord.gg/xander",
					Image = "link",
					ImageSize = 36,
					Buttons = {
						{ Title = "Copy Website", Icon = "globe", Variant = "Primary", Callback = fn18 },
						{ Title = "Copy Discord", Icon = "messages-square", Variant = "Secondary", Callback = fn19 },
					},
				})
			end

			RunService.Heartbeat:Wait()
			fn12()
			local v22 = _G
			v22.LastPlantPos = nil
			v22.LastPlantIdx = 0

			local function fn13()
				local function fn_shared_1(arg)
					local match = tostring(arg or ""):match("^%s*(.-)%s*$")

					if match ~= "" then
						if match ~= "-- no configs --" then
							if match ~= "__autosave" then
								if not match:find("[\\/:*?\"<>|]") then
									return match
								end
							end

							return nil
						end

						return nil
					end

					return nil
				end

				local v23 = tostring

				local name = v11.name
				local str, str2, v24, v25, v26

				if name then
					str = v23(name)
				else
					str = v23("")
				end
				str2 = ""
				v24 = nil
				v25 = nil
				v26 = fn_shared_1

				local function fn14()
					if configManager then
						local ok, result = pcall(function()
							return configManager:AllConfigs()
						end)

						if ok then
							if type(result) == "table" then
								local tbl3 = {}

								for _, v27 in ipairs(result) do
									if v27 ~= "__autosave" then
										table.insert(tbl3, v27)
									end
								end

								table.sort(tbl3)
								return tbl3
							end
						end

						return {}
					end

					return {}
				end

				local function fn15()
					if v24 then
						local tbl3 = fn14()

						if #tbl3 == 0 then
							tbl3 = { "-- no configs --" }
						end

						v24:Refresh(tbl3)
						return
					end
				end

				local v27 = v16:Section({ Title = "Config", Icon = "database", Box = true, BoxBorder = true, Opened = true })

				if configManager then
					v27:Input({
						Title = "Config Name",
						Placeholder = "Type config name...",
						Callback = function(arg)
							str2 = tostring(arg or "")
						end,
					})

					v27:Button({
						Title = "Create Config",
						Icon = "file-plus-2",
						Callback = function()
							local created = v26(str2)
							if not created then
								fn4("Config", "Enter a valid config name first", "triangle-alert", 3)
								return
							end

							local ok, result = pcall(function()
								local v28 = configManager:CreateConfig(created)

								if v.PendingFlags then
									for k, pendingFlag in pairs(v.PendingFlags) do
										v28:Register(k, pendingFlag)
									end
								end

								v28:Save()
							end)

							if ok then
								str = created

								if v11.enabled then
									v18(true, created)
								end

								fn15()
							end

							local v28 = fn4
							local str3, str4

							if ok then
								str3 = "Created: " .. created
								str4 = "check"
							else
								str3 = "Error: " .. tostring(result)
								str4 = "triangle-alert"
							end

							v28("Config", str3, str4, 3)
						end,
					})

					local tbl3 = fn14()

					if #tbl3 == 0 then
						tbl3 = { "-- no configs --" }
					end

					v24 = v27:Dropdown({
						Title = "Select Config",
						Values = tbl3,
						Value = tbl3[1],
						Callback = function(arg)
							if type(arg) ~= "table" then
								if arg then
									if arg == "-- no configs --" then
										return
									end
									str = arg
									if v11.enabled then
										v18(true, arg)
										return
									end
								end
							else
								local v28 = arg[1]

								if v28 then
									arg = v28
									if arg == "-- no configs --" then
										return
									end
									str = arg
									if v11.enabled then
										v18(true, arg)
										return
									end
								elseif arg then
									if arg == "-- no configs --" then
										return
									end
									str = arg
									if v11.enabled then
										v18(true, arg)
										return
									end
								end
							end
						end,
					})

					v25 = v27:Toggle({
						Title = "Auto Load Config",
						Value = v11.enabled == true,
						Callback = function(arg)
							local flag5 = arg == true
							local autoLoadSet = v26(str)

							if flag5 then
								if not autoLoadSet then
									v18(false, "")

									task.defer(function()
										v25:Set(false)
									end)

									if not UIBuilding then
										if not flag3 then
											fn4("Config", "Select config before enabling auto load", "triangle-alert", 3)
											return
										end
									end

									return
								end
							end

							v18(flag5, autoLoadSet or "")

							if not UIBuilding then
								if not flag3 then
									local v28 = fn4
									local str3

									if flag5 then
										str3 = "Auto load set: " .. autoLoadSet
									else
										str3 = "Auto load disabled"
									end

									v28("Config", str3, "check", 2)
									return
								end
							end
						end,
					})

					v27:Toggle({
						Title = "Auto Save Config",
						Value = flag2,
						Callback = function(arg)
							flag2 = arg == true
							v17()

							if flag2 then
								fn7()
							end

							if not UIBuilding then
								if not flag3 then
									local v28 = fn4
									local str3

									if flag2 then
										str3 = "Auto save enabled"
									else
										str3 = "Auto save disabled"
									end

									v28("Config", str3, "check", 2)
									return
								end
							end
						end,
					})

					local function fn16()
						local loaded = v26(str)
						if not loaded then
							fn4("Config", "Select config first", "triangle-alert", 3)
							return
						end
						flag3 = true

						local ok, result = pcall(function()
							local v28 = configManager:CreateConfig(loaded)

							if v.PendingFlags then
								for k, pendingFlag in pairs(v.PendingFlags) do
									v28:Register(k, pendingFlag)
								end
							end

							v28:Load()
						end)

						local function fn17()
							flag3 = false
							fn9()
						end

						task.delay(1, fn17)
						local v28 = fn4
						local str3, str4

						if ok then
							str3 = "Loaded: " .. loaded
							str4 = "check"
						else
							str3 = "Error: " .. tostring(result)
							str4 = "triangle-alert"
						end

						v28("Config", str3, str4, 3)
					end

					v27:Button({ Title = "Load Config", Icon = "download", Callback = fn16 })

					v27:Button({
						Title = "Overwrite Config",
						Icon = "save",
						Callback = function()
							local overwritten = v26(str)
							if not overwritten then
								fn4("Config", "Select config first", "triangle-alert", 3)
								return
							end

							local ok, result = pcall(function()
								local v28 = configManager:CreateConfig(overwritten)

								if v.PendingFlags then
									for k, pendingFlag in pairs(v.PendingFlags) do
										v28:Register(k, pendingFlag)
									end
								end

								v28:Save()
							end)

							local v28 = fn4
							local str3, str4

							if ok then
								str3 = "Overwritten: " .. overwritten
								str4 = "check"
							else
								str3 = "Error: " .. tostring(result)
								str4 = "triangle-alert"
							end

							v28("Config", str3, str4, 3)
						end,
					})

					local function fn17()
						local deleted = v26(str)
						if not deleted then
							fn4("Config", "Select config first", "triangle-alert", 3)
							return
						end

						local ok, result = pcall(function()
							if configManager.DeleteConfig then
								return configManager:DeleteConfig(deleted)
							end
							return configManager:CreateConfig(deleted):Delete()
						end)

						if ok then
							if result ~= false then
								if v11.name == deleted then
									v18(false, "")

									if v25 then
										v25:Set(false)
									end
								end

								str = ""
								fn15()
							end
						end

						local v28 = fn4
						local str3, str4

						if ok then
							if result ~= false then
								str3 = "Deleted: " .. deleted

								if result ~= false then
									str4 = "check"
								else
									str4 = "triangle-alert"
								end
							else
								str3 = "Delete failed"

								if result ~= false then
									str4 = "check"
								else
									str4 = "triangle-alert"
									v28("Config", str3, str4, 3)
									return
								end
							end
						else
							str3 = "Delete failed"
							str4 = "triangle-alert"
							v28("Config", str3, str4, 3)
							return
						end

						v28("Config", str3, str4, 3)
					end

					v27:Button({ Title = "Delete Config", Icon = "trash-2", Callback = fn17 })

					v27:Button({
						Title = "Refresh Config List",
						Icon = "refresh-cw",
						Callback = function()
							fn15()
							fn4("Config", "Config list refreshed", "check", 2)
						end,
					})
				else
					v27:Paragraph({
						Title = "Config unavailable",
						Desc = "This WindUI build did not provide ConfigManager.",
						Image = "triangle-alert",
						ImageSize = 34,
					})
				end

				v16:Space()
				local settingsInterface = fn10(v16:Section({ Title = "Interface", Icon = "panel-top", Box = true, BoxBorder = true, Opened = true }), "Settings_Interface")

				local function fn16(arg)
					local name2

					if typeof(arg) ~= "EnumItem" then
						local v28 = tostring
						arg = arg or ""
						name2 = v28(arg)
					else
						name2 = arg.Name

						if not name2 then
							name2 = tostring(arg or "")
						end
					end

					local v28 = Enum.KeyCode[name2]
					if v28 then
						v:SetToggleKey(v28)
						return
					end
				end

				settingsInterface:Keybind({ Title = "Toggle UI Key", Flag = "Settings_UIToggleKey", Value = "RightShift", Callback = fn16 })

				settingsInterface:Slider({
					Title = "UI Scale",
					Desc = "Default: 0.9",
					Flag = "Settings_UIScale09",
					Value = { Min = 0.65, Max = 1.15, Default = 0.9 },
					Step = 0.05,
					Callback = function(arg)
						v:SetUIScale(math.clamp(tonumber(arg) or 0.9, 0.65, 1.15))
					end,
				})

				local function fn17(arg)
					flag = arg == true
				end

				settingsInterface:Toggle({ Title = "Notifications", Flag = "Settings_Notifications", Value = true, Callback = fn17 })

				settingsInterface:Button({
					Title = "Center Window",
					Icon = "scan",
					Callback = function()
						v:SetToTheCenter()
						fn4("Interface", "Window moved to the center", "check", 2)
					end,
				})

				v16:Space()
				local settingsAppearance = fn10(v16:Section({ Title = "Appearance", Icon = "palette", Box = true, BoxBorder = true, Opened = true }), "Settings_Appearance")
				local tbl3 = {}

				for k in pairs(lib:GetThemes()) do
					table.insert(tbl3, k)
				end

				table.sort(tbl3)

				settingsAppearance:Dropdown({
					Title = "Select Theme",
					Flag = "Settings_SelectedTheme",
					Values = tbl3,
					Value = nowUsingTheme,
					Callback = function(arg)
						if type(arg) == "table" then
							arg = arg[1] or arg
						end

						nowUsingTheme = arg
					end,
				})

				settingsAppearance:Button({
					Title = "Apply Theme",
					Callback = function()
						if nowUsingTheme then
							lib:SetTheme(nowUsingTheme)
							v13()
							fn4("Theme Applied", "Now using theme: " .. nowUsingTheme, "check", 2)
							return
						end
					end,
				})

				settingsAppearance:Paragraph({
					Title = "Clean background",
					Desc = "Background artwork is disabled for the Xander interface.",
					Image = "moon",
					ImageSize = 34,
				})

				v16:Space()

				v16:Section({ Title = "About Xander", Icon = "circle-help", Box = true, Opened = true }):Paragraph({
					Title = "99 Nights in the Forest",
					Desc = [[Owner & Developer: Nissqwa (@uhiez)
Website: https://xander.wispbyte.org
Discord: https://discord.gg/xander]],
					Image = "info",
					ImageSize = 34,
				})
			end

			RunService.Heartbeat:Wait()

			fn13()
			fn8()

			local function fn14()
				if type(fn11) == "function" then
					fn11()
				end

				local genv2

				if getgenv then
					genv2 = getgenv() or _G
				else
					genv2 = _G
					genv2.Fn_Running = false
					genv2.fn_running = false
					return
				end

				genv2.Fn_Running = false
				genv2.fn_running = false
			end

			v:OnClose(function()
				fn7()
				fn14()
			end)

			v:OnOpen(function()
				local genv2

				if type(getgenv) ~= "function" then
					genv2 = _G
				else
					genv2 = getgenv()

					if not genv2 then
						genv2 = _G
						genv2.Fn_Running = true
						genv2.fn_running = true
						return
					end
				end

				genv2.Fn_Running = true
				genv2.fn_running = true
			end)

			v:OnDestroy(fn14)
			return
		end
	end
end
