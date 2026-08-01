
echo "line one - changed by main branch" > conflict-test.txt
echo "line one - changed by feature branch" > conflict-test.tx
git add conflict-test.txt
git commit -m "update line from main branch"
