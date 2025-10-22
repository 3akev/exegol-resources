NVIM_VERSION='v0.11.4'
HELIX_VERSION='25.07.1'
KITTY_VERSION='v0.43.1'
CAPA_VERSION='v9.2.1'
LF_VERSION='r38'
RG_VERSION='14.1.1'
FD_VERSION='v10.3.0'
PISTOL_VERSION='v0.5.3'
ilspy_VERSION='v7.2-rc'

here=$(dirname "$(realpath "$0")")
bin_dir=$(realpath "$here/../bin")

download_nvim() {
	url="https://github.com/neovim/neovim/releases/download/${NVIM_VERSION}/nvim-linux-x86_64.tar.gz"
	wget -q --show-progress --progress=bar:force:noscroll "$url" -O /tmp/nvim.tar.gz
	mkdir -p "${here}"/nvim
	tar -xaf /tmp/nvim.tar.gz -C "${here}"/nvim --strip-components=1
}

download_helix() {
	url="https://github.com/helix-editor/helix/releases/download/${HELIX_VERSION}/helix-${HELIX_VERSION}-x86_64-linux.tar.xz"
	wget -q --show-progress --progress=bar:force:noscroll "$url" -O /tmp/helix.tar.xz
	mkdir -p "${here}"/helix
	tar -xaf /tmp/helix.tar.xz -C "${here}"/helix --strip-components=1
}

download_kitty() {
	url2="https://github.com/kovidgoyal/kitty/releases/download/${KITTY_VERSION}/kitty-${KITTY_VERSION#v}-x86_64.txz"
	wget -q --show-progress --progress=bar:force:noscroll "$url2" -O /tmp/kitty.tar.xz
	mkdir -p "${here}"/kitty
	tar -xaf /tmp/kitty.tar.xz -C "${here}"/kitty
}

download_ripgrep() {
	url2="https://github.com/BurntSushi/ripgrep/releases/download/${RG_VERSION}/ripgrep-${RG_VERSION}-x86_64-unknown-linux-musl.tar.gz"
	wget -q --show-progress --progress=bar:force:noscroll "$url2" -O /tmp/ripgrep.tar.gz
	mkdir /tmp/ripgrep
	tar -xaf /tmp/ripgrep.tar.gz --strip-components=1 -C /tmp/ripgrep
	cp /tmp/ripgrep/rg "${here}/bigbin/rg"
}

download_fdfind() {
	url2="https://github.com/sharkdp/fd/releases/download/${FD_VERSION}/fd-${FD_VERSION}-x86_64-unknown-linux-gnu.tar.gz"
	wget -q --show-progress --progress=bar:force:noscroll "$url2" -O /tmp/fdfind.tar.gz
	mkdir /tmp/fdfind
	tar -xaf /tmp/fdfind.tar.gz --strip-components=1 -C /tmp/fdfind
	cp /tmp/fdfind/fd "${here}/bigbin/fd"
}

download_kitty_src() {
	url2="https://github.com/kovidgoyal/kitty/releases/download/${KITTY_VERSION}/kitty-${KITTY_VERSION#v}.tar.xz"
	wget -q --show-progress --progress=bar:force:noscroll "$url2" -O /tmp/kitty.tar.xz
	mkdir -p "${here}"/kitty_src
	tar -xaf /tmp/kitty.tar.xz -C "${here}"/kitty_src --strip-components=1
}

download_binja() {
	url="https://cdn.binary.ninja/installers/binaryninja_free_linux.zip"
	wget -q --show-progress --progress=bar:force:noscroll "$url" -O /tmp/binja.zip
	mkdir -p "${here}/binaryninja"
	unzip -q -o /tmp/binja.zip -d /tmp/binja_temp
	mv /tmp/binja_temp/binaryninja "${here}/"
	rm -rf /tmp/binja_temp
}

download_ghidra() {
	url="https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_11.0.3_build/ghidra_11.0.3_PUBLIC_20240410.zip"
	wget -q --show-progress --progress=bar:force:noscroll "$url" -O /tmp/ghidra.zip
	unzip -q -o /tmp/ghidra.zip -d /tmp/ghidra_temp
	mv /tmp/ghidra_temp/* "${here}/ghidra"
	rm -rf /tmp/ghidra_temp
}

download_ilspy() {
	url="https://github.com/icsharpcode/AvaloniaILSpy/releases/download/${ilspy_VERSION}/Linux.x64.Release.zip"
	wget -q --show-progress --progress=bar:force:noscroll "$url" -O /tmp/ilspy.zip
	unzip -o /tmp/ilspy.zip -d /tmp/
	unzip -o /tmp/ILSpy-linux-x64-Release.zip -d /tmp/ilspy_temp
	mv /tmp/ilspy_temp/artifacts/linux-x64 "${here}/ilspy"
	rm -rf /tmp/ilspy_temp
}

download_progs() {
	mkdir -p "${here}"/bigbin

	[[ ! -d ./nvim ]] && download_nvim
	[[ ! -d ./helix ]] && download_helix
	[[ ! -d ./kitty ]] && download_kitty
	[[ ! -d ./kitty_src ]] && download_kitty_src
	[[ ! -d ./binaryninja ]] && download_binja
	[[ ! -d ./ghidra ]] && download_ghidra
	[[ ! -d ./ilspy ]] && download_ilspy
}

tentative_download_bigbin() {
	url=$1
	output_file=$2
	outpath="${here}/bigbin/$output_file"
	if [ ! -f "$outpath" ]; then
		wget -q --show-progress --progress=bar:force:noscroll "$url" -O "$outpath"
		chmod +x "$outpath"
		return 0
	fi
	return 1
}

download_bigbins() {
	cerberus_url="https://github.com/h311d1n3r/Cerberus/releases/download/2.0/ubuntu-22.04"
	tentative_download_bigbin "$cerberus_url" cerberus

	capa_url="https://github.com/mandiant/capa/releases/download/${CAPA_VERSION}/capa-${CAPA_VERSION}-linux.zip"
	if tentative_download_bigbin "$capa_url" capa; then
		unzip -o "${here}/bigbin/capa" -d "${here}/bigbin"
		rm -f "${here}/bigbin/capa.zip"
	fi

	lf_url="https://github.com/gokcehan/lf/releases/download/${LF_VERSION}/lf-linux-amd64.tar.gz"
	if tentative_download_bigbin "$lf_url" _lf; then
		tar -xaf "${here}/bigbin/_lf" -C "${here}/bigbin"
		mv -f "${here}/bigbin/lf" "${here}/bigbin/_lf"
	fi

	pistol_url="https://github.com/doronbehar/pistol/releases/download/${PISTOL_VERSION}/pistol-static-linux-x86_64"
	tentative_download_bigbin "$pistol_url" pistol

	[[ ! -f "${here}/bigbin/rg" ]] && download_ripgrep
	[[ ! -f "${here}/bigbin/fd" ]] && download_fdfind

}

make_links() {
	ln -srf "${here}/nvim/bin/nvim" "${bin_dir}/nvim"
	ln -srf "${here}/helix/hx" "${bin_dir}/helix"
	ln -srf "${here}/helix/hx" "${bin_dir}/hx"
	ln -srf "${here}/kitty/bin/kitty" "${bin_dir}/kitty"
	ln -srf "${here}/kitty/bin/kitten" "${bin_dir}/kitten"
	ln -srf "${here}/ghidra/ghidraRun" "${bin_dir}/ghidra"
	ln -srf "${here}/ilspy/ILSpy" "${bin_dir}/ILSpy"

	for file in "${here}"/bigbin/*; do
		filename=$(basename "$file")
		ln -srf "$file" "${bin_dir}/$filename"
	done
}

download_progs
download_bigbins
make_links
