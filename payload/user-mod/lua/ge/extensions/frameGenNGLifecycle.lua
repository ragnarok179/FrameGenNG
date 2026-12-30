local M = {}

local logTag = "FrameGenNG"
local shutdownSignalPath = "/temp/frame_generation_shutdown.signal"

local worldSignal = "/temp/frame_generation_world.signal"

local function clearWorld()
  if FS:fileExists(worldSignal) then
    FS:removeFile(worldSignal)
  end
end

M.onClientPreStartMission = clearWorld
M.onClientEndMission = clearWorld
M.onExtensionUnloaded = clearWorld

function M.onWorldReadyState(state)
  if state == 2 then
    if not writeFile(worldSignal, tostring(os.time()) .. "\n") then
      log("W", logTag, "Could not signal world readiness for Vulkan SDR")
    end
  else
    clearWorld()
  end
end

local function clearStaleSignal()
  clearWorld()
  if FS:fileExists(shutdownSignalPath) then
    FS:removeFile(shutdownSignalPath)
  end
end

function M.onExtensionLoaded()
  clearStaleSignal()
  log("I", logTag, "Lifecycle bridge loaded")
end

function M.onPreExit()
  clearWorld()
  local written = writeFile(shutdownSignalPath, tostring(os.time()) .. "\n")
  if written then
    log("I", logTag, "Frame-generation shutdown signal written")
  else
    log("E", logTag, "Unable to write the frame-generation shutdown signal")
  end
end

return M

