# Focus on Kubernetes (Node-level via DaemonSet)

이 디렉터리는 Focus를 쿠버네티스의 모든 노드에 1개씩 배포하기 위한 매니페스트입니다.

## 1) 컨테이너 이미지 빌드/푸시

프로젝트 루트에서 실행:

```bash
docker build -t <REGISTRY>/focus:latest .
docker push <REGISTRY>/focus:latest
```

그 다음 [k8s/focus.yaml]의 `image` 값을 실제 레지스트리 경로로 변경합니다.

## 2) 설정값 입력

[k8s/focus-all.yaml]의 ConfigMap 섹션에서 아래 값을 환경에 맞게 수정합니다.

- `WHATAP_LICENSE`
- `WHATAP_HOST`
- `WHATAP_PCODE`

## 3) 배포

```bash
kubectl apply -f k8s/focus.yaml
```

## 4) 확인

```bash
kubectl -n whatap-focus get ds focus
kubectl -n whatap-focus get pods -o wide
kubectl -n whatap-focus logs -l app=focus --tail=100
```

원하는 상태:
- DaemonSet `DESIRED == CURRENT == READY`
- 각 노드당 Pod 1개

## 참고

- ConfigMap으로 관리하는 변수는 `WHATAP_LICENSE`, `WHATAP_HOST`, `WHATAP_PCODE` 3개입니다.
- `category=node_resource`, `diskenabled=false`, `nicenabled=false` 값은 `resource.sh` 내부 불변값입니다.
- 노드 리소스 접근을 위해 `hostPID`, `hostNetwork`, `privileged` 및 host `/proc`, `/sys`, `/etc` 마운트를 사용합니다.
