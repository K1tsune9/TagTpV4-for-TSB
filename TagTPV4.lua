repeat
	task.wait(0.25)
	print("Finding")
until
game.Players.LocalPlayer.Character ~= nil and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") ~= nil

warn("Kitsune TP Loaded")


local plr = game.Players.LocalPlayer
local chr = plr.Character or plr.CharacterAdded:Wait()
local hum = chr:FindFirstChildWhichIsA("Humanoid")
local RootPart = chr:FindFirstChild("HumanoidRootPart")
local UIS = game:GetService("UserInputService")

script.Parent = chr--Do this to delete the script with the character when they die



local kill_pos = Vector3.new(2e3, workspace.FallenPartsDestroyHeight + 6 , 2e3)
local VoidDirectionType = "Forward"---Down,Up, Forward
local TrackingType:string = "HumanoidRootPart"--Change between HumanoidRootPart or Torso(in case other hackers use rootpart displacement scripts)


local Emergency_Pos = RootPart.Position--save an emergency position if I get sent to void just in case(reffering to destroy parts height)



local can_tp = false
local db = false
local victim = nil --starts as nil
local h = nil  --this will highlight the tagged player but starts as nil


local Tagging_Key = Enum.KeyCode.E
local Pos_Loop_Key = Enum.KeyCode.R
local Emergency_Loop_Key = Enum.KeyCode.T
local Void_Tp_Key = Enum.UserInputType.MouseButton3
local Flip_VoidDirectionKey = Enum.KeyCode.Z
local ChangeDetectionPart_Key = Enum.KeyCode.Backquote


local Offset_Inc_Key = Enum.KeyCode.C
local Offset_Dec_Key = Enum.KeyCode.V


local Offset = -3 --the offest behind character
local offset_increase, offset_decrease = 0.75,0.75

local max_offset, min_Offset = 325,-325



local AO





local tp_connection
local stay_atVoid_connection

local last_pos--save for when teleporting to void to teleport back to


local bv



----------UI STUFF in mobile is the device-------------------
local M_UI

local Tag_Button
local TagButtonTouchEvent

local TP_Button
local TPButtonTouchEvent

local Increase_Offset_Button, Decrease_Offset_Button
local Inc_ButtonTouchEvent, Dec_ButtonTouchEvent
local Increase_Offset, Decrease_Offset = false,false

local Emergency_Tp_Button
local EmergencyButtonTouchEvent

local Void_TP_Button
local VoidTPButtonTouchEvent

local FlipDirection_Button
local FlipDirectionButtonTouchEvent


local ChangeTrackType_Button
local ChangeTrackType_ButtonButtonTouchEvent


-------------------------------------------------------------


----------local sounds---------------------------
local Tag_Sound = Instance.new("Sound", script)
Tag_Sound.SoundId = "rbxassetid://121398322392593"
Tag_Sound.Volume = 1
Tag_Sound:Play()


local Untag_Sound = Instance.new("Sound", script)
Untag_Sound.SoundId = "rbxassetid://6351509719"
Untag_Sound.Volume = 1
Untag_Sound:Play()


local TP_Sound = Instance.new("Sound", script)
TP_Sound.SoundId = "rbxassetid://137200693534872"
TP_Sound.Volume = 1
TP_Sound:Play()


local Emergency_TP_Sound = Instance.new("Sound", script)
Emergency_TP_Sound.SoundId = "rbxassetid://131094450192090"
Emergency_TP_Sound.Volume = 1
Emergency_TP_Sound:Play()



local Void_TP_Sound = Instance.new("Sound", script)
Void_TP_Sound.SoundId = "rbxassetid://136081560081353"
Void_TP_Sound.Volume = 1
Void_TP_Sound:Play()



-------------------------------------------------






-----------------------------------------------


function findNearestTorso(pos)
	local list = game.Workspace:GetDescendants()
	local HRP = nil
	local dist = 1500
	local temp = nil
	local human = nil
	local temp2 = nil
	for x = 1, #list do
		temp2 = list[x]
		if (temp2.className == "Model") and (temp2 ~= chr) then		
			temp = temp2:findFirstChild(TrackingType)
			human = temp2:findFirstChild("Humanoid")
			if (temp ~= nil) and (human ~= nil) and (human.Health > 0) then
				if (temp.Position - pos).magnitude < dist then
					HRP = temp
					dist = (temp.Position - pos).magnitude
				end
			end
		end
	end
	return HRP
end

---------------------------------------------



game:GetService("UserInputService").InputBegan:Connect(function(input, gpe)
	game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)--disable backpack
	if gpe == false and hum.Health > 0 then

		
		if game:GetService("UserInputService").TouchEnabled == true then
			--print("Make Phone UI")
			if M_UI == nil then
				M_UI = Instance.new("ScreenGui", plr.PlayerGui)
				M_UI.Name = "TagSystem"
				
				Tag_Button = Instance.new("TextButton", M_UI)
				Tag_Button.Name = "TagButton"
				Tag_Button.Text = Tag_Button.Name
				Tag_Button.BackgroundColor3 = Color3.fromRGB(100,0,0)
				Tag_Button.TextColor3 = Color3.fromRGB(255,255,255)
				Tag_Button.TextScaled = true
				Tag_Button.Size = UDim2.new(0.1,0,0.15,0)
				Tag_Button.Position = UDim2.new(0.7,0,0.1,0)
				Tag_Button.BackgroundTransparency = 0.65
				Tag_Button.TextTransparency = 0.65
				
				TP_Button = Instance.new("TextButton", M_UI)
				TP_Button.Name = "Tag Teleport"
				TP_Button.Text = TP_Button.Name
				TP_Button.BackgroundColor3 = Color3.fromRGB(255,0,0)
				TP_Button.TextColor3 = Color3.fromRGB(255, 255, 0)
				TP_Button.TextScaled = true
				TP_Button.Size = UDim2.new(0.1,0,0.15,0)
				TP_Button.Position = UDim2.new(0.7,0,0.3,0)
				TP_Button.BackgroundTransparency = 0.65
				TP_Button.TextTransparency = 0.65
				
				Increase_Offset_Button = Instance.new("TextButton", M_UI)
				Increase_Offset_Button.Name = "Increase Offset"
				Increase_Offset_Button.Text = Increase_Offset_Button.Name
				Increase_Offset_Button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Increase_Offset_Button.TextColor3 = Color3.fromRGB(0, 255, 0)
				Increase_Offset_Button.TextScaled = true
				Increase_Offset_Button.Size = UDim2.new(0.05,0,0.1,0)
				Increase_Offset_Button.Position = UDim2.new(0.675,0,0.5,0)
				Increase_Offset_Button.BackgroundTransparency = 0.65
				Increase_Offset_Button.TextTransparency = 0.65
				
				
				Decrease_Offset_Button = Instance.new("TextButton", M_UI)
				Decrease_Offset_Button.Name = "Decrease Offset"
				Decrease_Offset_Button.Text = Decrease_Offset_Button.Name
				Decrease_Offset_Button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Decrease_Offset_Button.TextColor3 = Color3.fromRGB(255, 0, 0)
				Decrease_Offset_Button.TextScaled = true
				Decrease_Offset_Button.Size = UDim2.new(0.05,0,0.1,0)
				Decrease_Offset_Button.Position = UDim2.new(0.775,0,0.5,0)
				Decrease_Offset_Button.BackgroundTransparency = 0.65
				Decrease_Offset_Button.TextTransparency = 0.65
				
				
				Emergency_Tp_Button = Instance.new("TextButton", M_UI)
				Emergency_Tp_Button.Name = "Emergency Teleport"
				Emergency_Tp_Button.Text = Emergency_Tp_Button.Name
				Emergency_Tp_Button.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
				Emergency_Tp_Button.TextColor3 = Color3.fromRGB(255, 255, 255)
				Emergency_Tp_Button.TextScaled = true
				Emergency_Tp_Button.Size = UDim2.new(0.1,0,0.15,0)
				Emergency_Tp_Button.Position = UDim2.new(0.575,0,0.2125,0)
				Emergency_Tp_Button.BackgroundTransparency = 0.65
				Emergency_Tp_Button.TextTransparency = 0.65
				
				Void_TP_Button = Instance.new("TextButton", M_UI)
				Void_TP_Button.Name = "Void Teleport"
				Void_TP_Button.Text = Void_TP_Button.Name
				Void_TP_Button.BackgroundColor3 = Color3.fromRGB(112, 0, 168)
				Void_TP_Button.TextColor3 = Color3.fromRGB(0, 0, 255)
				Void_TP_Button.TextScaled = true
				Void_TP_Button.Size = UDim2.new(0.1,0,0.15,0)
				Void_TP_Button.Position = UDim2.new(0.1,0,0.175,0)
				Void_TP_Button.BackgroundTransparency = 0.65
				Void_TP_Button.TextTransparency = 0.65
				
				FlipDirection_Button = Instance.new("TextButton", M_UI)
				FlipDirection_Button.Name = "Flip Void Direction"
				FlipDirection_Button.Text = FlipDirection_Button.Name
				FlipDirection_Button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				FlipDirection_Button.TextColor3 = Color3.fromRGB(255, 255, 255)
				FlipDirection_Button.TextScaled = true
				FlipDirection_Button.Size = UDim2.new(0.1,0,0.15,0)
				FlipDirection_Button.Position = UDim2.new(0.1,0,0,0)
				FlipDirection_Button.BackgroundTransparency = 0.65
				FlipDirection_Button.TextTransparency = 0.65
				
				
				ChangeTrackType_Button = Instance.new("TextButton", M_UI)
				ChangeTrackType_Button.Name = "Track Type:\\n"..TrackingType
				ChangeTrackType_Button.Text = ChangeTrackType_Button.Name
				ChangeTrackType_Button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				ChangeTrackType_Button.TextColor3 = Color3.fromRGB(255, 255, 255)
				ChangeTrackType_Button.TextScaled = true
				ChangeTrackType_Button.Size = UDim2.new(0.1,0,0.15,0)
				ChangeTrackType_Button.Position = UDim2.new(0.1,0,0.35,0)
				ChangeTrackType_Button.BackgroundTransparency = 0.65
				ChangeTrackType_Button.TextTransparency = 0.65
				
				
				
			else--Ui already existed
				
				if TagButtonTouchEvent == nil then
					TagButtonTouchEvent = Tag_Button.TouchTap:Connect(function()
						

						

						if victim == nil and stay_atVoid_connection == nil then--Start a tag
							print("tagging")

							if findNearestTorso(RootPart.Position) ~= nil then
								victim = findNearestTorso(RootPart.Position).Parent
								print(victim.Name)

								if h == nil then
									h = Instance.new("Highlight", victim)
									h.FillColor = Color3.fromRGB(255,0,0)
									h.OutlineColor = Color3.fromRGB(255,255,0)
									h.OutlineTransparency = 0
									h.FillTransparency = 0.75
								end

								if Tag_Sound ~= nil then
									Tag_Sound:Play()
								end


							else
								print("Could not find")
							end



						elseif victim ~= nil and stay_atVoid_connection == nil then --Untag
							print("Untagging")

							if victim ~= nil then
								victim = nil
								hum:ChangeState(Enum.HumanoidStateType.GettingUp)
							end

							if h ~= nil then
								h:Destroy()
								h = nil
							end


							if tp_connection ~= nil then
								tp_connection:Disconnect()
							end

							if bv ~= nil then
								bv:Destroy()
								bv = nil

								local temp_bv = Instance.new("BodyVelocity", chr.Head)
								temp_bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
								temp_bv.Velocity = Vector3.zero
								game.Debris:AddItem(temp_bv,0.15)
							end


							if Untag_Sound ~= nil then
								Untag_Sound:Play()
							end


						end--end of victim check

						

					end)
				end
				
				if TPButtonTouchEvent == nil then
					TPButtonTouchEvent = TP_Button.TouchTap:Connect(function()



						if victim ~= nil and tp_connection == nil then		


							tp_connection = game:GetService("RunService").RenderStepped:Connect(function()

								if victim ~= nil and victim:findFirstChild(TrackingType) ~= nil then

									if (Vector3.new( victim:findFirstChild(TrackingType).Position.X + victim:findFirstChild(TrackingType):GetVelocityAtPosition(victim:findFirstChild(TrackingType).Position).X, victim:findFirstChild(TrackingType).Position.Y + victim:findFirstChild(TrackingType):GetVelocityAtPosition(victim:findFirstChild(TrackingType).Position).Y, victim:findFirstChild(TrackingType).Position.Z + victim:findFirstChild("HumanoidRootPart"):GetVelocityAtPosition(victim:findFirstChild(TrackingType).Position).Z ).Y/4) > (workspace.FallenPartsDestroyHeight * 1)+ math.abs(victim:findFirstChild(TrackingType):GetVelocityAtPosition(victim:findFirstChild(TrackingType).Position).Y) or RootPart.Position.Y < workspace.FallenPartsDestroyHeight + 125 then--prevent other hackers from noclipping near the void and taking you with them


										--print((Vector3.new( victim:findFirstChild("HumanoidRootPart").Position.X + victim:findFirstChild("HumanoidRootPart"):GetVelocityAtPosition(victim:findFirstChild("HumanoidRootPart").Position).X, victim:findFirstChild("HumanoidRootPart").Position.Y + victim:findFirstChild("HumanoidRootPart"):GetVelocityAtPosition(victim:findFirstChild("HumanoidRootPart").Position).Y, victim:findFirstChild("HumanoidRootPart").Position.Z + victim:findFirstChild("HumanoidRootPart"):GetVelocityAtPosition(victim:findFirstChild("HumanoidRootPart").Position).Z ).Y/4) - ((workspace.FallenPartsDestroyHeight*1) + math.abs(victim:findFirstChild("HumanoidRootPart"):GetVelocityAtPosition(victim:findFirstChild("HumanoidRootPart").Position).Y)))





										--print("Wont die in void, Proceed")

										hum.Sit = true
										RootPart.AssemblyLinearVelocity = Vector3.zero
										RootPart.AssemblyAngularVelocity = Vector3.zero
										chr:PivotTo( CFrame.lookAt(victim:findFirstChild(TrackingType).Position + (victim:findFirstChild(TrackingType).CFrame.UpVector * 1)  + (victim:findFirstChild(TrackingType).CFrame.LookVector * Offset) + (victim:findFirstChild(TrackingType):GetVelocityAtPosition(victim:findFirstChild(TrackingType).Position) * 0.15), victim:findFirstChild(TrackingType).Position + victim:findFirstChild(TrackingType).CFrame.UpVector * 1))


										if bv == nil then
											bv = Instance.new("BodyVelocity", RootPart)
											bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
											bv.Velocity = Vector3.zero
										end


										if Increase_Offset == true and Decrease_Offset == false then
											print("Zoom in")

											if victim ~= nil then
												if (Offset + offset_increase) < max_offset and (Offset + offset_increase) ~= 0 then
													Offset = Offset + offset_increase
												elseif (Offset + offset_increase) < max_offset and (Offset + offset_increase) == 0 then
													Offset = (Offset + (offset_increase * 2))
												else
													Offset = max_offset
												end

											end


										end


										if Decrease_Offset == true and Increase_Offset == false then
											print("Zoom Out")


											if victim ~= nil then
												if (Offset - offset_decrease) > min_Offset and (Offset - offset_decrease) ~= 0 then
													Offset = Offset - offset_decrease
												elseif (Offset - offset_decrease) > min_Offset and (Offset - offset_decrease) == 0 then
													Offset = (Offset - (offset_decrease*2))
												end

											end


										end






									else
										print("Prevent void Death")

										chr:PivotTo(CFrame.new(Emergency_Pos) * RootPart.CFrame.Rotation)
										print("Untagging")

										if Emergency_TP_Sound ~= nil then
											Emergency_TP_Sound:Play()
										end

										if victim ~= nil then
											victim = nil
											hum:ChangeState(Enum.HumanoidStateType.GettingUp)
										end

										if h ~= nil then
											h:Destroy()
											h = nil
										end


										if tp_connection ~= nil then
											tp_connection:Disconnect()
										end

										if bv ~= nil then
											bv:Destroy()
											bv = nil
										end

										local temp_bv = Instance.new("BodyVelocity", chr.Head)
										temp_bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
										temp_bv.Velocity = Vector3.zero
										game.Debris:AddItem(temp_bv,0.5)

										hum.Sit = false

									end

								else	

									victim = nil
									print("Untagging")


									hum:ChangeState(Enum.HumanoidStateType.GettingUp)


									if h ~= nil then
										h:Destroy()
										h = nil
									end


									if tp_connection ~= nil then
										tp_connection:Disconnect()
									end

									if bv ~= nil then
										bv:Destroy()
										bv = nil
									end

									local temp_bv = Instance.new("BodyVelocity", chr.Head)
									temp_bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
									temp_bv.Velocity = Vector3.zero
									game.Debris:AddItem(temp_bv,0.5)

									hum.Sit = false



								end
							end)


							if TP_Sound ~= nil then
								TP_Sound:Play()
							end


						elseif victim ~= nil and tp_connection ~= nil then


							if tp_connection ~= nil then
								tp_connection:Disconnect()
								tp_connection = nil

							end


							if bv ~= nil then
								bv:Destroy()
								bv = nil


								local temp_bv = Instance.new("BodyVelocity", chr.Head)
								temp_bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
								temp_bv.Velocity = Vector3.zero
								game.Debris:AddItem(temp_bv,0.05)
							end


							hum.Sit = false


						end


					end)
				end
				
				
				
				if Inc_ButtonTouchEvent == nil then
					Inc_ButtonTouchEvent = Increase_Offset_Button.InputBegan:Connect(function(input)
					
					if input.UserInputType == Enum.UserInputType.Touch then
						Increase_Offset = true
					end
					
					Increase_Offset_Button.InputEnded:Connect(function(input)
						
						if input.UserInputType == Enum.UserInputType.Touch then
								
								Increase_Offset = false
							
						end

					end)
						
				end)
						
				end
				
				
				
				
				if Dec_ButtonTouchEvent == nil then
				Dec_ButtonTouchEvent = Decrease_Offset_Button.InputBegan:Connect(function(input)



						if input.UserInputType == Enum.UserInputType.Touch then
							Decrease_Offset = true
						end

						Decrease_Offset_Button.InputEnded:Connect(function(input)

							if input.UserInputType == Enum.UserInputType.Touch then

								Decrease_Offset = false

							end

						end)



					end)
				end
				
				
				

				if EmergencyButtonTouchEvent == nil then
					EmergencyButtonTouchEvent = Emergency_Tp_Button.TouchTap:Connect(function()


						if stay_atVoid_connection ~= nil then
							stay_atVoid_connection:Disconnect()
							stay_atVoid_connection = nil
						end


						chr:PivotTo(CFrame.new(Emergency_Pos) * RootPart.CFrame.Rotation)
						hum:ChangeState(Enum.HumanoidStateType.GettingUp)
						RootPart.AssemblyLinearVelocity = Vector3.zero
						RootPart.AssemblyAngularVelocity = Vector3.zero

						if Emergency_TP_Sound ~= nil then
							Emergency_TP_Sound:Play()
						end

						if victim ~= nil then
							victim = nil
						end
						if h ~= nil then
							h:Destroy()
							h = nil
						end

						if bv ~= nil then
							bv:Destroy()
							bv = nil
						end

						if AO ~= nil then
							AO:Destroy()
							AO = nil
						end

						if tp_connection ~= nil then
							tp_connection:Disconnect()
							tp_connection = nil
						end

						hum.Sit = false


					end)
				end
				
				
				
				if VoidTPButtonTouchEvent == nil then
					VoidTPButtonTouchEvent = Void_TP_Button.TouchTap:Connect(function()




						if stay_atVoid_connection == nil then

							last_pos = RootPart.CFrame

							if tp_connection ~= nil then
								tp_connection:Disconnect()
							end

							if bv ~= nil then
								bv:Destroy()
								bv = Instance.new("BodyVelocity", RootPart)
								bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
								bv.Velocity = Vector3.zero
							else
								bv = Instance.new("BodyVelocity", RootPart)
								bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
								bv.Velocity = Vector3.zero
							end

							if victim ~= nil then
								victim = nil
							end	

							if h ~= nil then
								h:Destroy()
								h = nil
							end

							RootPart.AssemblyLinearVelocity = Vector3.new(0,5,0)
							RootPart.AssemblyAngularVelocity = Vector3.zero


							if Void_TP_Sound ~= nil then
								Void_TP_Sound:Play()
							end

							stay_atVoid_connection = game:GetService("RunService").RenderStepped:Connect(function()
								hum.Sit = true

								if VoidDirectionType == "Down" then
									chr:PivotTo( CFrame.lookAt(kill_pos , kill_pos  + Vector3.new(0,-15,0) )       )
								elseif VoidDirectionType == "Up" then
									chr:PivotTo( CFrame.lookAt(kill_pos , kill_pos  + Vector3.new(0,15,0) )       )
								elseif VoidDirectionType == "Forward" then
									chr:PivotTo( CFrame.lookAt(kill_pos , kill_pos  + Vector3.new(0,-15,0) )   * CFrame.Angles(math.rad(90),math.rad(0),math.rad(0))    )
								end

								RootPart.AssemblyLinearVelocity = Vector3.new(0,5,0)
								RootPart.AssemblyAngularVelocity = Vector3.zero


								if AO == nil then
									AO = Instance.new("AlignOrientation", RootPart)
									AO.Attachment0 = RootPart:FindFirstChild("RootAttachment")
									AO.Mode = Enum.OrientationAlignmentMode.OneAttachment
									if VoidDirectionType == "Down" then
										AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,-5,0))
									elseif VoidDirectionType == "Up" then
										AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,5,0))
									elseif VoidDirectionType == "Forward" then
										AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,5,0)) * CFrame.Angles(math.rad(90),math.rad(0),math.rad(0))
									end
									AO.RigidityEnabled = true
								else
									if VoidDirectionType == "Down" then
										AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,-5,0))
									elseif VoidDirectionType == "Up" then
										AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,5,0))
									elseif VoidDirectionType == "Forward" then
										AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,5,0)) * CFrame.Angles(math.rad(90),math.rad(0),math.rad(0))
									end
								end


								if bv == nil then
									bv = Instance.new("BodyVelocity", RootPart)
									bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
									bv.Velocity = Vector3.new(0,5,0)
								else
									bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
									bv.Velocity = Vector3.new(0,5,0)
								end

							end)	




						else
							print("back to last pos")
							stay_atVoid_connection:Disconnect()
							stay_atVoid_connection = nil
							chr:PivotTo(last_pos)

							if Void_TP_Sound ~= nil then
								Void_TP_Sound:Play()
							end

							hum.Sit = false
							RootPart.AssemblyLinearVelocity = Vector3.zero
							RootPart.AssemblyAngularVelocity = Vector3.zero


							if bv ~= nil then
								bv:Destroy()
								bv = nil
							end

							if AO ~= nil then
								AO:Destroy()
								AO = nil
							end

						end	





					end)
				end
				
				
				
				
				if FlipDirectionButtonTouchEvent == nil then
					FlipDirectionButtonTouchEvent = FlipDirection_Button.TouchTap:Connect(function()




						if VoidDirectionType == "Down" then
							VoidDirectionType = "Up"
						elseif VoidDirectionType == "Up" then
							VoidDirectionType = "Forward"
						elseif VoidDirectionType == "Forward" then
							VoidDirectionType = "Down"
						end



					end)
				end
				
				
				
				if ChangeTrackType_ButtonButtonTouchEvent == nil then
					ChangeTrackType_ButtonButtonTouchEvent = ChangeTrackType_Button.TouchTap:Connect(function()

					
						if TrackingType == "HumanoidRootPart" then
							TrackingType = "Torso"
							--warn("Torso")
						elseif TrackingType == "Torso" then
							TrackingType = "HumanoidRootPart"
							--warn("RootPart")
						end
						
						ChangeTrackType_Button.Text = "Track Type:"..TrackingType


					end)
				end
				
			end
		end
		
		
		
		
		
		
		
		
		------PC STUFF
		if input.KeyCode == Tagging_Key then


			if victim == nil and stay_atVoid_connection == nil then--Start a tag
				print("tagging")

				if findNearestTorso(RootPart.Position) ~= nil then
					victim = findNearestTorso(RootPart.Position).Parent
					print(victim.Name)

					if h == nil then
						h = Instance.new("Highlight", victim)
						h.FillColor = Color3.fromRGB(255,0,0)
						h.OutlineColor = Color3.fromRGB(255,255,0)
						h.OutlineTransparency = 0
						h.FillTransparency = 0.75
					end

					if Tag_Sound ~= nil then
						Tag_Sound:Play()
					end


				else
					print("Could not find")
				end



			elseif victim ~= nil and stay_atVoid_connection == nil then --Untag
				print("Untagging")

				if victim ~= nil then
					victim = nil
					hum:ChangeState(Enum.HumanoidStateType.GettingUp)
				end

				if h ~= nil then
					h:Destroy()
					h = nil
				end


				if tp_connection ~= nil then
					tp_connection:Disconnect()
				end

				if bv ~= nil then
					bv:Destroy()
					bv = nil

					local temp_bv = Instance.new("BodyVelocity", chr.Head)
					temp_bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
					temp_bv.Velocity = Vector3.zero
					game.Debris:AddItem(temp_bv,0.15)
				end


				if Untag_Sound ~= nil then
					Untag_Sound:Play()
				end


			end--end of victim check



		elseif input.KeyCode == Emergency_Loop_Key then

			if stay_atVoid_connection ~= nil then
				stay_atVoid_connection:Disconnect()
				stay_atVoid_connection = nil
			end


			chr:PivotTo(CFrame.new(Emergency_Pos) * RootPart.CFrame.Rotation)
			hum:ChangeState(Enum.HumanoidStateType.GettingUp)
			RootPart.AssemblyLinearVelocity = Vector3.zero
			RootPart.AssemblyAngularVelocity = Vector3.zero
			
			if Emergency_TP_Sound ~= nil then
				Emergency_TP_Sound:Play()
			end
			
			if victim ~= nil then
				victim = nil
			end
			if h ~= nil then
				h:Destroy()
				h = nil
			end

			if bv ~= nil then
				bv:Destroy()
				bv = nil
			end

			if AO ~= nil then
				AO:Destroy()
				AO = nil
			end

			if tp_connection ~= nil then
				tp_connection:Disconnect()
				tp_connection = nil
			end

			hum.Sit = false

		elseif input.KeyCode == Pos_Loop_Key then

			if victim ~= nil and tp_connection == nil then		


				tp_connection = game:GetService("RunService").RenderStepped:Connect(function()
					
					if victim ~= nil and victim:findFirstChild(TrackingType) ~= nil then

					if (Vector3.new( victim:findFirstChild(TrackingType).Position.X + victim:findFirstChild(TrackingType):GetVelocityAtPosition(victim:findFirstChild(TrackingType).Position).X, victim:findFirstChild(TrackingType).Position.Y + victim:findFirstChild(TrackingType):GetVelocityAtPosition(victim:findFirstChild(TrackingType).Position).Y, victim:findFirstChild(TrackingType).Position.Z + victim:findFirstChild("HumanoidRootPart"):GetVelocityAtPosition(victim:findFirstChild(TrackingType).Position).Z ).Y/4) > (workspace.FallenPartsDestroyHeight * 1)+ math.abs(victim:findFirstChild(TrackingType):GetVelocityAtPosition(victim:findFirstChild(TrackingType).Position).Y) or RootPart.Position.Y < workspace.FallenPartsDestroyHeight + 125 then--prevent other hackers from noclipping near the void and taking you with them


						--print((Vector3.new( victim:findFirstChild("HumanoidRootPart").Position.X + victim:findFirstChild("HumanoidRootPart"):GetVelocityAtPosition(victim:findFirstChild("HumanoidRootPart").Position).X, victim:findFirstChild("HumanoidRootPart").Position.Y + victim:findFirstChild("HumanoidRootPart"):GetVelocityAtPosition(victim:findFirstChild("HumanoidRootPart").Position).Y, victim:findFirstChild("HumanoidRootPart").Position.Z + victim:findFirstChild("HumanoidRootPart"):GetVelocityAtPosition(victim:findFirstChild("HumanoidRootPart").Position).Z ).Y/4) - ((workspace.FallenPartsDestroyHeight*1) + math.abs(victim:findFirstChild("HumanoidRootPart"):GetVelocityAtPosition(victim:findFirstChild("HumanoidRootPart").Position).Y)))





						--print("Wont die in void, Proceed")

						hum.Sit = true
						RootPart.AssemblyLinearVelocity = Vector3.zero
						RootPart.AssemblyAngularVelocity = Vector3.zero
						chr:PivotTo( CFrame.lookAt(victim:findFirstChild(TrackingType).Position + (victim:findFirstChild(TrackingType).CFrame.UpVector * 1)  + (victim:findFirstChild(TrackingType).CFrame.LookVector * Offset) + (victim:findFirstChild(TrackingType):GetVelocityAtPosition(victim:findFirstChild(TrackingType).Position) * 0.15), victim:findFirstChild(TrackingType).Position + victim:findFirstChild(TrackingType).CFrame.UpVector * 1))


						if bv == nil then
							bv = Instance.new("BodyVelocity", RootPart)
							bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
							bv.Velocity = Vector3.zero
						end


						if UIS:IsKeyDown(Offset_Inc_Key) then
							print("Zoom in")

							if victim ~= nil then
								if (Offset + offset_increase) < max_offset and (Offset + offset_increase) ~= 0 then
									Offset = Offset + offset_increase
								elseif (Offset + offset_increase) < max_offset and (Offset + offset_increase) == 0 then
									Offset = (Offset + (offset_increase * 2))
								else
									Offset = max_offset
								end

							end


						end


						if UIS:IsKeyDown(Offset_Dec_Key) then
							print("Zoom Out")


							if victim ~= nil then
								if (Offset - offset_decrease) > min_Offset and (Offset - offset_decrease) ~= 0 then
									Offset = Offset - offset_decrease
								elseif (Offset - offset_decrease) > min_Offset and (Offset - offset_decrease) == 0 then
									Offset = (Offset - (offset_decrease*2))
								end

							end


						end






					else
						print("Prevent void Death")

						chr:PivotTo(CFrame.new(Emergency_Pos) * RootPart.CFrame.Rotation)
						print("Untagging")
						
						if Emergency_TP_Sound ~= nil then
							Emergency_TP_Sound:Play()
						end

						if victim ~= nil then
							victim = nil
							hum:ChangeState(Enum.HumanoidStateType.GettingUp)
						end

						if h ~= nil then
							h:Destroy()
							h = nil
						end


						if tp_connection ~= nil then
							tp_connection:Disconnect()
						end

						if bv ~= nil then
							bv:Destroy()
							bv = nil
						end

						local temp_bv = Instance.new("BodyVelocity", chr.Head)
						temp_bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
						temp_bv.Velocity = Vector3.zero
						game.Debris:AddItem(temp_bv,0.5)

						hum.Sit = false

					end
						
					else	
						
						victim = nil
						print("Untagging")


						hum:ChangeState(Enum.HumanoidStateType.GettingUp)
						
						
						if h ~= nil then
							h:Destroy()
							h = nil
						end


						if tp_connection ~= nil then
							tp_connection:Disconnect()
						end

						if bv ~= nil then
							bv:Destroy()
							bv = nil
						end

						local temp_bv = Instance.new("BodyVelocity", chr.Head)
						temp_bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
						temp_bv.Velocity = Vector3.zero
						game.Debris:AddItem(temp_bv,0.5)

						hum.Sit = false
						
						
						
					end
					end)
				
				
				if TP_Sound ~= nil then
					TP_Sound:Play()
				end
				

			elseif victim ~= nil and tp_connection ~= nil then


				if tp_connection ~= nil then
					tp_connection:Disconnect()
					tp_connection = nil

				end


				if bv ~= nil then
					bv:Destroy()
					bv = nil


					local temp_bv = Instance.new("BodyVelocity", chr.Head)
					temp_bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
					temp_bv.Velocity = Vector3.zero
					game.Debris:AddItem(temp_bv,0.05)
				end


				hum.Sit = false


			end

		elseif input.UserInputType == Void_Tp_Key then

			if stay_atVoid_connection == nil then

				last_pos = RootPart.CFrame

				if tp_connection ~= nil then
					tp_connection:Disconnect()
				end

				if bv ~= nil then
					bv:Destroy()
					bv = Instance.new("BodyVelocity", RootPart)
					bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
					bv.Velocity = Vector3.zero
				else
					bv = Instance.new("BodyVelocity", RootPart)
					bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
					bv.Velocity = Vector3.zero
				end

				if victim ~= nil then
					victim = nil
				end	

				if h ~= nil then
					h:Destroy()
					h = nil
				end

				RootPart.AssemblyLinearVelocity = Vector3.new(0,5,0)
				RootPart.AssemblyAngularVelocity = Vector3.zero
				
				
				if Void_TP_Sound ~= nil then
					Void_TP_Sound:Play()
				end

				stay_atVoid_connection = game:GetService("RunService").RenderStepped:Connect(function()
					hum.Sit = true
					
					if VoidDirectionType == "Down" then
						chr:PivotTo( CFrame.lookAt(kill_pos , kill_pos  + Vector3.new(0,-15,0) )       )
					elseif VoidDirectionType == "Up" then
						chr:PivotTo( CFrame.lookAt(kill_pos , kill_pos  + Vector3.new(0,15,0) )       )
					elseif VoidDirectionType == "Forward" then
						chr:PivotTo( CFrame.lookAt(kill_pos , kill_pos  + Vector3.new(0,-15,0) )   * CFrame.Angles(math.rad(90),math.rad(0),math.rad(0))    )
					end
					
					RootPart.AssemblyLinearVelocity = Vector3.new(0,5,0)
					RootPart.AssemblyAngularVelocity = Vector3.zero


					if AO == nil then
						AO = Instance.new("AlignOrientation", RootPart)
						AO.Attachment0 = RootPart:FindFirstChild("RootAttachment")
						AO.Mode = Enum.OrientationAlignmentMode.OneAttachment
						if VoidDirectionType == "Down" then
							AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,-5,0))
						elseif VoidDirectionType == "Up" then
							AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,5,0))
						elseif VoidDirectionType == "Forward" then
							AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,5,0)) * CFrame.Angles(math.rad(90),math.rad(0),math.rad(0))
						end
						AO.RigidityEnabled = true
					else
						if VoidDirectionType == "Down" then
							AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,-5,0))
						elseif VoidDirectionType == "Up" then
							AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,5,0))
						elseif VoidDirectionType == "Forward" then
							AO.CFrame = CFrame.lookAt(RootPart.Position, RootPart.Position + Vector3.new(0,5,0)) * CFrame.Angles(math.rad(90),math.rad(0),math.rad(0))
						end
					end


					if bv == nil then
						bv = Instance.new("BodyVelocity", RootPart)
						bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
						bv.Velocity = Vector3.new(0,5,0)
					else
						bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
						bv.Velocity = Vector3.new(0,5,0)
					end

				end)	




			else
				print("back to last pos")
				stay_atVoid_connection:Disconnect()
				stay_atVoid_connection = nil
				chr:PivotTo(last_pos)
				
				if Void_TP_Sound ~= nil then
					Void_TP_Sound:Play()
				end
				
				hum.Sit = false
				RootPart.AssemblyLinearVelocity = Vector3.zero
				RootPart.AssemblyAngularVelocity = Vector3.zero


				if bv ~= nil then
					bv:Destroy()
					bv = nil
				end

				if AO ~= nil then
					AO:Destroy()
					AO = nil
				end

			end	



		elseif input.KeyCode == Flip_VoidDirectionKey then
			
			if VoidDirectionType == "Down" then
				VoidDirectionType = "Up"
			elseif VoidDirectionType == "Up" then
				VoidDirectionType = "Forward"
			elseif VoidDirectionType == "Forward" then
				VoidDirectionType = "Down"
			end
			
			
			
		elseif input.KeyCode == ChangeDetectionPart_Key then
			
			if TrackingType == "HumanoidRootPart" then
				TrackingType = "Torso"
				--warn("Torso")
			elseif TrackingType == "Torso" then
				TrackingType = "HumanoidRootPart"
				--warn("RootPart")
			end
			
		end--end of inputs



	end
end)



---anti void death-------
game:GetService("RunService").RenderStepped:Connect(function()
	if RootPart.Position.Y < workspace.FallenPartsDestroyHeight + 125 and stay_atVoid_connection == nil then
		chr:PivotTo(CFrame.new(Emergency_Pos) * RootPart.CFrame.Rotation)
		
		if Emergency_TP_Sound ~= nil then
			Emergency_TP_Sound:Play()
		end

		local temp_bv = Instance.new("BodyVelocity", chr.Head)
		temp_bv.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
		temp_bv.Velocity = Vector3.zero
		game.Debris:AddItem(temp_bv,0.5)
	end
end)


