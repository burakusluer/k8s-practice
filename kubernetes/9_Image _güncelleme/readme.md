# Image güncelleme

> bu işlemi ayrıca hem yaml dosyasını editleyerek hemde kubectl edit özelliğini kullanarak yapabilirsiniz. Bu ders ve check edilebilirlik için `kubectl set image` kullanmalısınız

1. `first-deployment` adıyla `nginx` imajından tek podlu bir deployment nesnesi oluşturun
2. ardından ilgili deployment nesnesini listeleyin
3. deployment imajını `redis` olacak şekilde değiştirin
4. tekrar listeleyin

- not: bu işlem sırasında tmux ile yan pencere açıp deployment nesnesini watch etmenizi öneririm image değişikliğinde deployment yeni replicaset ve yeni replicaset de yeni podları oluşturucak