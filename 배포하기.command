#!/bin/zsh -il
# 실수맞아: 이 폴더의 index.html을 Vercel에 올린다
cd "$(dirname "$0")" || exit 1
echo "실수맞아를 Vercel에 올립니다."
if ! npx -y vercel@latest whoami; then
  echo "브라우저가 열리면 Vercel에 로그인하고 허용을 눌러 주세요."
  npx -y vercel@latest login || { echo "로그인이 안 됐습니다. 이 화면을 캡처해 주세요."; read "?Enter를 누르면 닫힙니다."; exit 1; }
fi
if npx -y vercel@latest deploy --prod --yes; then
  echo "끝났습니다. 위의 .vercel.app 주소를 제출하세요."
else
  echo "배포가 안 됐습니다. 이 화면을 캡처해 주세요."
fi
read "?Enter를 누르면 닫힙니다."
