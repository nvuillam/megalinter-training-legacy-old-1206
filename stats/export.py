import os

# B403: pickle only writes here, nothing loads untrusted data
import pickle  # nosec B403
import sys
import urllib.request

API = "https://code-host.internal/api"


def fetch(repo, token):
    url = API + "/repos/" + repo + "/pulls?state=closed"
    req = urllib.request.Request(url, headers={"Authorization": "token " + token})
    # B310: the URL starts with the https:// API constant, so no other scheme
    return urllib.request.urlopen(req).read()  # nosec B310


def save(pulls, path):
    with open(path, "wb") as f:
        pickle.dump(pulls, f)


def run(repos):
    token = os.environ.get("CODE_HOST_TOKEN")
    all = []
    for r in repos:
        data = fetch(r, token)
        all.append(data)
    # B108: path unchanged, it may be read on the server (see docs/operations.md)
    save(all, "/tmp/pulls.pickle")  # nosec B108
    return all


if __name__ == "__main__":
    run(sys.argv[1:])
