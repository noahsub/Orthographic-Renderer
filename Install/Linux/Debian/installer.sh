# version number variable
# read the version number from the version file
version=$(<../../../VERSION)
version=${version:1}
# package name variable
name="orthographic-renderer_$version"

# Remove the tmp directory if it exists
rm -rf tmp

# Remove the .deb file if it exists
rm -f orthographic-renderer_$version.deb

# Create tmp Directory in current directory
mkdir -p tmp/usr/local/bin/orthographic-renderer
mkdir -p tmp/usr/share/applications

# publish the dotnet core application
cd ../../..
dotnet publish -c Release -r linux-x64 --self-contained -o ./Install/Linux/Debian/tmp/usr/local/bin/orthographic-renderer
cd Install/Linux/Debian

# Create the DEBIAN directory
mkdir -p tmp/DEBIAN

# Create the control file
cat > tmp/DEBIAN/control <<EOL
Package: orthographic-renderer
Version: $version
Maintainer: noahsub
Architecture: amd64
Description: A tool for rendering orthographic views of 3D models, designed to replace traditional CPU rendering in CAD software. It is optimized for both speed and quality, featuring parallel rendering capabilities and GPU acceleration via OPTIX and CUDA.
EOL

# Rename the binary to remove spaces
mv tmp/usr/local/bin/orthographic-renderer/Orthographic\ Renderer \
   tmp/usr/local/bin/orthographic-renderer/orthographic-renderer

# Make the binary executable
chmod +x tmp/usr/local/bin/orthographic-renderer/orthographic-renderer

# Create the desktop file (fixed)
cat > tmp/usr/share/applications/orthographic-renderer.desktop <<EOL
[Desktop Entry]
Version=$version
Name=Orthographic Renderer
Exec=/usr/local/bin/orthographic-renderer/orthographic-renderer
Icon=/usr/local/bin/orthographic-renderer/Assets/Icons/green_cube.png
Type=Application
Terminal=false
Categories=Graphics;3DGraphics;
EOL

# Build the package
dpkg-deb --build tmp orthographic-renderer_$version.deb

# Remove the tmp directory
rm -rf tmp
