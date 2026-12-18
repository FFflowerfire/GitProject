echo "---link---"
echo "Mode:1.https 2.ssh"
read Mode
echo "Web:" && read opt
echo "project Name" && read Name
if [ "$Mode" = "1" ]; then
git remote add "$Name" "$opt"
echo "okay please at the path running command"
elif [ "$Mode" = "2" ]; then
echo "private key:" && read path
echo "password(original text):" && read SSH
cat "$path" >> ./temp
p1=$(cat "./temp")
if [ "$p1" = "$SSH" ]; then
git remote add "$Name" master
echo "okay please at the path running command"
rm -f ./temp
else
echo "password incorrect"
rm -f ./temp
fi
fi