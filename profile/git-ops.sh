# 1. develop提交推送
git checkout develop
git status
git add .
git commit -m "feat: 升级springboot版本"
git push origin develop

# 2. master合并develop
git checkout master
git pull origin master
git merge develop
git push origin master

# 3. 切回develop
git checkout develop
