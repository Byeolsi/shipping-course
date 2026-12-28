# Jenkins 중급편 배송비 실습

`Jenkinsfile`은 Maven으로 테스트한다. 2회차에서 로컬 배포 단계를 추가한다.

- 브라우저의 실습용 Jenkins는 `http://localhost:18081/`
- 2회차 앱은 `http://localhost:18083/health`와 `http://localhost:18083/fee?total=40000` 
- 레지스트리는 `localhost:15000`
- Kubernetes 명령은 실습용 `course.kubeconfig`와 `kind-mid-course` context 사용
- `../recipes`에는 12·17·18회차 Jenkinsfile 예제
Check the automatic main build.
Lesson 4 - verify the Jenkins merge rule.
Lesson 5 - verify the merge webhook.
