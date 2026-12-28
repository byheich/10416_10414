#!/bin/zsh -il
# 실수맞아: 바뀐 파일을 커밋하고 GitHub에 올린다
cd "$(dirname "$0")" || exit 1
finish() { read "?Enter를 누르면 닫힙니다."; exit $1; }

if [ -n "$(git status --porcelain)" ]; then
  echo "바뀐 파일:"; git status --short
  read "who?실제로 누가 만들었나요? (1 하진, 2 현준): "
  case "$who" in
    1) name="유하진"; mail="byheich@gmail.com" ;;
    2) name="박현준"; mail="$(git config silsu.hyunjun)"
       if [ -z "$mail" ]; then
         read "mail?현준 GitHub 이메일: "; git config silsu.hyunjun "$mail"
       fi ;;
    *) echo "1이나 2를 써 주세요. 저장하지 않았습니다."; finish 1 ;;
  esac
  read "msg?무엇을 했나요?: "
  [ -z "$msg" ] && { echo "한 일이 비어 있어서 저장하지 않았습니다."; finish 1; }
  git add -A && git -c user.name="$name" -c user.email="$mail" commit -m "$msg" || { echo "저장이 안 됐습니다. 이 화면을 캡처해 주세요."; finish 1; }
else
  echo "새로 바뀐 파일이 없습니다. 지난번 커밋에 이미 모두 들어 있습니다."
  echo "파일을 고치고 저장(Command+S)한 뒤에 다시 열어 주세요."
fi

if git push -u origin main; then
  echo "GitHub에 올라갔습니다."; git log --format='%h %an %s' -5
else
  echo "GitHub에 못 올렸습니다. 이 화면을 캡처해 주세요."
fi
finish 0
