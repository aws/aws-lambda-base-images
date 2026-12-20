FROM scratch
ADD x86_64/38d3e508157eaa13da1d5c1f6e44ec91aea192640163021ba72e8f9f1f4225a2.tar.xz /
ADD x86_64/6d8eb75c29f323e3a36690d6e34d43544385152b96b288c257331df977992532.tar.xz /
ADD x86_64/97307227b2363d799ae958677f59218a2ceccb06a2487c2e47c66c90bb434b34.tar.xz /
ADD x86_64/cb57485ea9b4ecc2a4bd9e972a2f76388b546e6cfc4b2144224b6e93a425b25b.tar.xz /
ADD x86_64/efbf9f664ce525e76d63311423fa10090843f54ceb8d5e77cef0542fe4bd4cfe.tar.xz /
ADD x86_64/fa8f69c237ee2c4bcd0fc8f035854a246c1680f27bfb96d2b69ec7fa4cdcebfe.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
