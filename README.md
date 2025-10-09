## nginx.conf の場所

/opt/homebrew/etc/nginx/

## nginx.conf の内容

### ポータル（静的 HTML）の場所の指定

(Home)  
root /Users/macmini2025/projects/apps_portal;  
index index.html;

(Portable)  
root /Users/maedamacpro/projects/apps_portal;  
index index.html;

## 社内ポータル

    <ul>
      <li><a href="/bot/">Botアプリ</a></li>
      <li><a href="/doc-manager/">書類管理アプリ</a></li>
      <li><a href="/minutes/">議事録アプリ</a></li>
    </ul>
