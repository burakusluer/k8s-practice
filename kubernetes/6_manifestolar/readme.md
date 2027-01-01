# Manifesto

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: first-pod
spec:
  containers:
    - name: first-pod
      image:
```

1. yukarıdaki gibi bit `pod.yaml`(ismi muhakkak pod.yaml olmalı check.sh bunu kontrol edecek) dosyası oluşturun (nginx imajı kullanın)
2. first-pod adlı image ı çalıştırması için `kubectl apply -f pod.yaml` manifestoyu uygulayın
3. podları listeyin ve `first-pod` un running durumunda olduğunu görün