version = "1.0.1"
local home = os.getenv("HOME")

package.path = home .. "/.config/xplr/plugins/?/init.lua;" .. home .. "/.config/xplr/plugins/?.lua;" .. package.path

--require("icons").setup()

-- Default icons
xplr.config.node_types.directory.meta.icon = ""
xplr.config.node_types.symlink.meta.icon = "󱅷"

local icons = {
	-- Documents
	pdf = "",
	txt = "",
	md = "󰍔",

	-- Archives
	zip = "",
	rar = "",
	gz = "",
	tar = "",
	["7z"] = "",
	npz = "",

	-- Images
	png = "",
	jpg = "",
	jpeg = "",
	webp = "",
	svg = "",

	mp4 = "",
	mkv = "",

	-- Java
	java = "",

	-- C++
	cpp = "󰙲",
	cc = "󰙲",
	cxx = "󰙲",
	hpp = "󰙲",

	-- C
	c = "󰙱",
	h = "󰙱",

	-- Python
	py = "",
	ipynb = "",
	npy = "",

	-- HTML
	html = "",

	-- Lua
	lua = "",

	-- QML
	qml = "",

	-- Microsoft Office documents
	doc = "󰈬",
	docx = "󰈬",
	docm = "󰈬",

	-- Microsoft Office spreadsheets
	xls = "󰈛",
	xlsx = "󰈛",
	xlsm = "󰈛",

	-- Microsoft Office presentations
	ppt = "󰈧",
	pptx = "󰈧",
	pptm = "󰈧",

	-- Microsoft Office Word templates
	dot = "󱀾",
	dotx = "󱀾",
	dotm = "󱀾",

	-- Microsoft Office Excel templates
	xlt = "󱀭",
	xltx = "󱀭",
	xltm = "󱀭",

	-- Microsoft Office PowerPoint templates
	pot = "󱀵",
	potx = "󱀵",
	potm = "󱀵",

	-- LibreOffice / OpenDocument
	odt = "", -- Writer
	ods = "", -- Calc
	odp = "", -- Impress

	-- OpenDocument templates
	ott = "",
	ots = "",
	otp = "",

	-- Legacy OpenOffice templates
	stw = "",
	stc = "",
	sti = "",

	-- CSV
	csv = "",

	-- LaTeX and BibTeX
	tex = "",
	sty = "",
	bib = "",
	bbl = "",

	-- Downloads and executables
	part = "󰥥",
	exe = "",

	mp3 = "", -- Music note

	-- Configuration
	toml = "",
	conf = "",
	ini = "",
	sh = "",

	[".gitignore"] = "",
	["uv.lock"] = "",
}
local mime = xplr.config.node_types.mime_essence
mime.application = mime.application or {}
mime.application["x-executable"] = { meta = { icon = "" } }

-- Programming language icons
local ext = xplr.config.node_types.extension

-- Apply icons without removing existing styles
for extension, icon in pairs(icons) do
	ext[extension] = ext[extension] or {}
	ext[extension].meta = ext[extension].meta or {}
	ext[extension].meta.icon = icon
end

-- Apply icons without overwriting existing settings
for extension, icon in pairs(icons) do
	ext[extension] = ext[extension] or {}
	ext[extension].meta = ext[extension].meta or {}
	ext[extension].meta.icon = icon
end

xplr.fn.custom.iso_modified = function(node)
	if not node.last_modified then
		return "-"
	end

	-- xplr timestamps are in nanoseconds
	local seconds = math.floor(node.last_modified / 1e9)

	return os.date("%Y-%m-%d %H:%M:%S", seconds)
end

-- Human-readable file types
local file_types = {
	-- Documents
	["application/pdf"] = "PDF document",
	["text/plain"] = "Plain text",
	["text/csv"] = "CSV document",
	["text/markdown"] = "Markdown document",
	["text/x-markdown"] = "Markdown document",
	
	-- Shell scripts
	["text/x-shellscript"] = "Shell script",
	["application/x-sh"] = "Shell script",

	-- Microsoft Office
	["application/vnd.openxmlformats-officedocument.wordprocessingml.document"] = "MS 2007- Word",
	["application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"] = "MS 2007- Excel",
	["application/vnd.openxmlformats-officedocument.presentationml.presentation"] = "MS 2007- PowerPoint",

	["application/msword"] = "MS 97-2003 Word",
	["application/vnd.ms-excel"] = "MS 97-2003 Excel",
	["application/vnd.ms-powerpoint"] = "MS 97-2003 PowerPoint",

	-- OpenDocument
	["application/vnd.oasis.opendocument.text"] = "OpenDocument text",
	["application/vnd.oasis.opendocument.spreadsheet"] = "OpenDocument spreadsheet",
	["application/vnd.oasis.opendocument.presentation"] = "OpenDocument presentation",

	-- Microsoft Office 2007+ Templates
	["application/vnd.openxmlformats-officedocument.wordprocessingml.template"] = "MS 2007+ Word template",
	["application/vnd.openxmlformats-officedocument.spreadsheetml.template"] = "MS 2007+ Excel template",
	["application/vnd.openxmlformats-officedocument.presentationml.template"] = "MS 2007+ PowerPoint template",

	-- Microsoft Office Macro-Enabled Templates
	["application/vnd.ms-word.template.macroEnabled.12"] = "MS Word macro template",
	["application/vnd.ms-excel.template.macroEnabled.12"] = "MS Excel macro template",
	["application/vnd.ms-powerpoint.template.macroEnabled.12"] = "MS PowerPoint macro template",

	-- Microsoft Office 97-2003 Templates
	["application/msword-template"] = "MS 97-2003 Word template",

	-- OpenDocument Templates
	["application/vnd.oasis.opendocument.text-template"] = "OpenDocument text template",
	["application/vnd.oasis.opendocument.spreadsheet-template"] = "OpenDocument spreadsheet template",
	["application/vnd.oasis.opendocument.presentation-template"] = "OpenDocument presentation template",

	-- Legacy OpenOffice.org 1.x Templates
	["application/vnd.sun.xml.writer.template"] = "OpenOffice Writer template",
	["application/vnd.sun.xml.calc.template"] = "OpenOffice Calc template",
	["application/vnd.sun.xml.impress.template"] = "OpenOffice Impress template",

	-- LaTeX and BibTeX
	["text/x-tex"] = "TeX source",
	["text/x-bibtex"] = "BibTeX bibliography",

	-- Archives
	["application/zip"] = "ZIP archive",
	["application/x-7z-compressed"] = "7-Zip archive",
	["application/x-rar"] = "RAR archive",
	["application/vnd.rar"] = "RAR archive",
	["application/x-tar"] = "TAR archive",
	["application/gzip"] = "Gzip compressed file",
	["application/x-compressed-tar"] = "Gzip TAR archive",

	-- Programming languages
	["text/x-python"] = "Python source",
	["text/x-csrc"] = "C source",
	["text/x-chdr"] = "C/C++ header",
	["text/x-c++src"] = "C++ source",
	["text/x-c++hdr"] = "C++ header",
	["text/x-java"] = "Java class",
	["text/x-java-source"] = "Java source",
	["application/java-archive"] = "Java archive",
	["application/x-java-archive"] = "Java archive",
	["application/x-json"] = "Jupyter Notebook",
	["text/html"] = "HTML file",
	["text/x-lua"] = "Lua source",
	["text/x-qml"] = "QML source",

	-- Executables
	["application/x-ms-dos-executable"] = "Windows executable",
	["application/x-msdownload"] = "Windows executable",
	["application/vnd.microsoft.portable-executable"] = "Windows executable",

	-- Images
	["image/png"] = "PNG image",
	["image/jpeg"] = "JPEG image",
	["image/webp"] = "WebP image",

	-- Audio and video
	["video/mp4"] = "MP4 video",
	["audio/mpeg"] = "MP3 audio",
	["video/x-matroska"] = "Matroska video",

	["image/svg+xml"] = "Scalable Vector Graphic",

	["application/x-executable"] = "Linux executable",

	-- Configurations
	["text/x-toml"] = "TOML configuration",
	
}

-- Extension-based file types
local extension_types = {
	-- Documents
	md = "Markdown document",
	txt = "Plain text",
	csv = "CSV document",
	pdf = "PDF document",

	-- Microsoft Office
	docx = "Word document",
	xlsx = "Excel spreadsheet",
	pptx = "PowerPoint presentation",

	-- OpenDocument
	odt = "OpenDocument text",
	ods = "OpenDocument spreadsheet",
	odp = "OpenDocument presentation",

	-- Microsoft Office 97-2003 Templates
	dot = "MS 97-2003 Word template",
	xlt = "MS 97-2003 Excel template",
	pot = "MS 97-2003 PowerPoint template",

	-- Microsoft Office 2007+ Templates
	dotx = "MS 2007+ Word template",
	xltx = "MS 2007+ Excel template",
	potx = "MS 2007+ PowerPoint template",

	-- Microsoft Office Macro-Enabled Templates
	dotm = "MS Word macro template",
	xltm = "MS Excel macro template",
	potm = "MS PowerPoint macro template",

	-- OpenDocument Templates
	ott = "OpenDocument text template",
	ots = "OpenDocument spreadsheet template",
	otp = "OpenDocument presentation template",

	-- Legacy OpenOffice.org 1.x Templates
	stw = "OpenOffice Writer template",
	stc = "OpenOffice Calc template",
	sti = "OpenOffice Impress template",

	-- LaTeX and BibTeX
	tex = "LaTeX source",
	sty = "LaTeX style file",
	bbl = "LaTeX bibliography output",
	bib = "BibTeX bibliography",

	-- Programming
	java = "Java source",
	jar = "Java archive",
	c = "C source",
	h = "C/C++ header",
	cpp = "C++ source",
	cc = "C++ source",
	cxx = "C++ source",
	hpp = "C++ header",
	py = "Python source",
	ipynb = "Jupyter Notebook",
	npy = "NumPy array",
	npz = "NumPy archive",
	lua = "Lua source",
	qml = "QML source",

	-- Executables and downloads
	exe = "Windows executable",
	part = "Partial download",

	-- Configuration files
	toml = "TOML configuration",
	conf = "Configuration file",
	ini = "INI configuration",
	sh = "Shell script",
}

xplr.fn.custom.file_type = function(node)
	if node.is_symlink then
		return "Symlink"
	elseif node.is_dir then
		return "<DIR>"
	elseif node.relative_path:lower():match("%.tar%.gz$") then
		return "Gzip TAR archive"
	end

	local ext = node.relative_path:lower():match("%.([^.]+)$")
	if ext and extension_types[ext] then
		return extension_types[ext]
	end

	local mime = node.mime_essence or "Unknown"
	return file_types[mime] or mime
end

-- Resolve file owner UID to username
local owners = {}

for line in io.lines("/etc/passwd") do
	local name, uid = line:match("^([^:]+):[^:]*:(%d+):")
	if name and uid then
		owners[tonumber(uid)] = name
	end
end

xplr.fn.custom.file_owner = function(node)
	return owners[node.uid] or tostring(node.uid)
end

-- Column headers
xplr.config.general.table.header.cols = {
	{ format = "Name" },
	{ format = "Size" },
	{ format = "Type" },
	{ format = "Modified" },
	{ format = "Perms" },
	{ format = "Owner" },
}

-- Column values
xplr.config.general.table.row.cols = {
	{ format = "custom.colored_name" }, -- Name
	{ format = "custom.binary_size" }, -- Size
	{ format = "custom.file_type" }, -- Type
	{ format = "custom.iso_modified" }, -- Modified
	{ format = "builtin.fmt_general_table_row_cols_2" }, -- Perms
	{ format = "custom.file_owner" }, -- Owner
}

-- Column widths (must total 100%)
xplr.config.general.table.col_widths = {
	{ Percentage = 36 }, -- Name
	{ Percentage = 9 }, -- Size
	{ Percentage = 17 }, -- Type
	{ Percentage = 20 }, -- Modified
	{ Percentage = 11 }, -- Perms
	{ Percentage = 7 }, -- Owner
}

-- Default colors
local nt = xplr.config.node_types

nt.directory.style = {
	fg = "LightBlue",
	add_modifiers = { "Bold" },
}

nt.file.style = { fg = "White" }
nt.symlink.style = { fg = "Cyan" }

-- Colors by file extension
local colors = {
	pdf = "LightRed",
	zip = "Red",
	gz = "Red",
	tar = "Red",
	rar = "Red",
	["7z"] = "Red",
	npz = "Red",

	png = "LightMagenta",
	jpg = "LightMagenta",
	jpeg = "LightMagenta",
	webp = "LightMagenta",
	svg = "LightMagenta",

	py = "LightGreen",
	lua = "Blue",
	c = "Blue",
	h = "Magenta",
	cpp = "LightRed",
	java = "Red",
	ipynb = "Yellow",
	qml = "Green",

	md = "LightCyan",
	txt = "Gray",
	toml = "LightYellow",

	-- Microsoft Word + LibreOffice Writer
	doc = "LightCyan",
	docx = "LightCyan",
	docm = "LightCyan",
	dot = "LightCyan",
	dotx = "LightCyan",
	dotm = "LightCyan",
	odt = "LightCyan",
	ott = "LightCyan",
	stw = "LightCyan",

	-- Microsoft Excel + LibreOffice Calc
	xls = "LightGreen",
	xlsx = "LightGreen",
	xlsm = "LightGreen",
	xlt = "LightGreen",
	xltx = "LightGreen",
	xltm = "LightGreen",
	ods = "LightGreen",
	ots = "LightGreen",
	stc = "LightGreen",

	-- Microsoft PowerPoint + LibreOffice Impress
	ppt = "LightYellow",
	pptx = "LightYellow",
	pptm = "LightYellow",
	pot = "LightYellow",
	potx = "LightYellow",
	potm = "LightYellow",
	odp = "LightYellow",
	otp = "LightYellow",
	sti = "LightYellow",

	-- LaTeX and BibTeX
	tex = "Magenta",
	sty = "Magenta",
	bib = "Magenta",
	bbl = "Magenta",

	-- Downloads and executables
	part = "Yellow",
	exe = "LightRed",

	mp4 = "LightMagenta",
	mkv = "LightMagenta",
	mp3 = "LightMagenta",

	-- Configuration & Scripts
	toml = "Yellow",
	conf = "Yellow",
	ini = "Yellow",
	sh = "LightGreen",

	-- HTML
	html = { Rgb = { 227, 79, 38 } },
}

-- Apply colors while preserving icons

-- Color file icons and filenames identically
xplr.fn.custom.colored_name = function(m)
	local style = xplr.util.style_mix({
		xplr.util.lscolor(m.absolute_path),
		m.style,
	})

	-- Preserve tree indentation and selection markers
	local result = m.tree .. m.prefix

	-- Icon and filename share the same style
	if m.meta and m.meta.icon then
		result = result .. xplr.util.paint(m.meta.icon, style) .. " "
	end

	local name = m.relative_path
	if m.is_dir then
		name = name .. "/"
	end

	result = result .. xplr.util.paint(xplr.util.shell_escape(name), style) .. m.suffix .. " "

	-- Preserve symbolic link targets
	if m.is_symlink then
		result = result .. "-> "

		if m.is_broken then
			result = result .. "×"
		elseif m.symlink then
			local target = xplr.util.shorten(m.symlink.absolute_path, { base = m.parent })

			if m.symlink.is_dir then
				target = target .. "/"
			end

			result = result .. target
		end
	end

	return result
end

-- Combine icons and colors into one configuration
local extensions = {}

-- Assign icons
for extension, icon in pairs(icons) do
	extensions[extension] = {
		meta = { icon = icon },
	}
end

-- Assign colors without losing icons
for extension, color in pairs(colors) do
	local config = extensions[extension] or {}

	config.style = { fg = color }

	extensions[extension] = config
end

-- Apply the configuration to xplr
xplr.config.node_types.extension = extensions

-- ==========================================
-- FILE OPENING
-- ==========================================

xplr.fn.custom.open_focused = function(app)
	local node = app.focused_node

	if not node then
		return {}
	end

	-- Enter directories
	if node.is_dir then
		return { "Enter" }
	end

	-- Follow directory symlinks
	if node.is_symlink and node.canonical and node.canonical.is_dir then
		return { "FollowSymlink" }
	end

	local path = node.absolute_path:lower()
	local name = node.relative_path:lower()

	-- TXT -> Neovim
	local text_extensions = {
		txt = true,
		conf = true,
		lua = true,
		toml = true,
		ini = true,
		json = true,
		jsonc = true,
	}

	local ext = name:match("%.([^.]+)$")

	if ext and text_extensions[ext] then
		return {
			{
				BashExec0 = [[
                    nvim "${XPLR_FOCUS_PATH:?}"
                ]],
			},
		}
	end

	-- PDF routing
	if name:match("%.pdf$") then
		-- Default: Zathura
		local viewer = "zathura"

		-- Textbooks, articles and research papers: Sioyek
		if
			name:find("textbook", 1, true)
			or name:find("text-book", 1, true)
			or name:find("article", 1, true)
			or name:find("journal", 1, true)
			or name:find("research-paper", 1, true)
			or name:find("research_paper", 1, true)
			or name:find("research paper", 1, true)
			or path:find("/textbooks/", 1, true)
			or path:find("/articles/", 1, true)
			or path:find("/research-papers/", 1, true)
			or name:find("paper", 1, true)
		then
			viewer = "sioyek"
		end

		return {
			{
				BashExecSilently0 = "setsid -f " .. viewer .. ' "${XPLR_FOCUS_PATH:?}" >/dev/null 2>&1',
			},
		}
	end

	-- All other files: system default application
	return {
		{
			BashExecSilently0 = [[
                setsid -f xdg-open "${XPLR_FOCUS_PATH:?}" \
                    >/dev/null 2>&1
            ]],
		},
	}
end

-- KEYBINDINGS
local keys = xplr.config.modes.builtin.default.key_bindings.on_key

-- Automatic opener
local open_action = {
	help = "open file / enter directory",
	messages = {
		{ CallLua = "custom.open_focused" },
	},
}

keys.enter = open_action
keys.l = open_action
keys.right = open_action

-- MANUAL PDF OPENERS
local function pdf_opener(command, description)
	return {
		help = description,
		messages = {
			{
				BashExecSilently0 = 'case "${XPLR_FOCUS_PATH,,}" in '
					.. "*.pdf) setsid -f "
					.. command
					.. ' "${XPLR_FOCUS_PATH}" >/dev/null 2>&1 ;; '
					.. "esac",
			},
		},
	}
end

-- Shift+Z -> Zathura
keys.Z = pdf_opener("zathura", "open PDF in Zathura")

-- Shift+S -> Sioyek
keys.S = pdf_opener("sioyek", "open PDF in Sioyek")

-- Shift+P -> PdfCraft
keys.P = pdf_opener("pdfcraft", "open PDF in PdfCraft")

-- Enter, l, and Right Arrow perform the same action
local keys = xplr.config.modes.builtin.default.key_bindings.on_key

local open_action = {
	help = "open file / enter directory",
	messages = {
		{ CallLua = "custom.open_focused" },
	},
}
xplr.config.modes.builtin.default.key_bindings.on_key["R"] = {
	help = "bulk rename",
	messages = {
		{
			BashExec0 = [===[
                mapfile -d '' -t files < "${XPLR_PIPE_SELECTION_OUT:?}"

                if ((${#files[@]} == 0)); then
                    mapfile -d '' -t files < "${XPLR_PIPE_DIRECTORY_NODES_OUT:?}"
                fi

                if ((${#files[@]} > 0)); then
                    renamer --editor nvim "${files[@]}"
                fi
            ]===],
		},
		"ExplorePwd",
	},
}

xplr.fn.custom.binary_size = function(node)
	-- Do not show sizes for directories
	if node.is_dir then
		return ""
	end

	local size = node.size

	if not size then
		return "-"
	end

	local units = {
		"B",
		"KiB",
		"MiB",
		"GiB",
		"TiB",
		"PiB",
	}

	local i = 1

	while size >= 1024 and i < #units do
		size = size / 1024
		i = i + 1
	end

	if i == 1 then
		return string.format("%d B", size)
	end

	return string.format("%.1f %s", size, units[i])
end

keys.enter = open_action
keys.l = open_action
keys.right = open_action
xplr.config.general.initial_layout = "no_help_no_selection"
