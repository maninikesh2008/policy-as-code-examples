.RECIPEPREFIX := >
.PHONY: test lint validate deploy rollback cleanup

test:
>docker run --rm -v ${PWD}:/work openpolicyagent/conftest:latest test /work

lint:
>docker run --rm -v ${PWD}:/work openpolicyagent/opa:latest fmt --fail /work/opa/policies /work/conftest/policies

validate:
>docker run --rm -v ${PWD}:/work openpolicyagent/opa:latest eval -d /work/opa "data"

deploy:
>kubectl apply -f gatekeeper/templates -f gatekeeper/constraints -f kyverno/policies

rollback:
>kubectl delete -f gatekeeper/constraints -f kyverno/policies

cleanup:
>kubectl delete -f gatekeeper/templates -f gatekeeper/constraints -f kyverno/policies
