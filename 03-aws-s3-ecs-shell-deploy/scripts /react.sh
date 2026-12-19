function build() {
API_URL=$1
echo $API_URL
cd bia/client
npm install --legacy-peer-deps
echo " Iniciando build..."
VITE_API_URL=$API_URL npm run build
echo " Build finalizado"
cd ../..
}
