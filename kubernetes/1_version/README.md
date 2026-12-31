# pane-check

tmux pane'inin ekranını okuyup, beklenen metnin orada olup
olmadığını kontrol eden minik bir bash scripti.

Coddy tarzı alıştırmalar için: önce sen denemeyi yapıyorsun,
sonra script ekranı kontrol ediyor.

## Gereksinimler

- bash
- tmux
- kubectl (bu alıştırma için)

## Soru

> kubectl'ın sürüm bilgisini gösteren komutu çalıştır.
> Hem istemci (client) hem sunucu (server) sürümü ekranda görünmeli.

## Kullanım

1. tmux içinde denemeyi yap:

   ```bash
   kubectl version
   ```

2. Ekranı bölüp yeni bir pane aç:

   ```text
   Ctrl+b sonra %
   ```

3. Yeni pane'de kontrolü çalıştır:

   ```bash
   ./check.sh
   ```

Beklenen metin ekranda bulunursa:

```text
Success
```

Bulunamazsa:

```text
Fail
```

## Nasıl çalışıyor?

```bash
haystack=$(tmux capture-pane -p -t 0)
needle="kubectl version"
```

- `tmux capture-pane -p -t 0` ilk pane'in ekranını metin olarak alır
  (`haystack`, yani samanlık).
- `grep -Fq "$needle"` bu metnin içinde aranan ifadeyi
  (`needle`, yani iğne) düz metin olarak arar.
- Bulursa `Success`, bulamazsa `Fail` yazar ve `1` koduyla çıkar.

## Kendi sorunu yazmak

`check.sh` içindeki `needle` değerini değiştirmen yeterli:

```bash
needle="Client Version:"
```

Komutun kendisini değil çıktıyı kontrol etmek istersen
çıktıda geçen sabit bir ifadeyi yaz.
