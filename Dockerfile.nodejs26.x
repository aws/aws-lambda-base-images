FROM scratch
ADD x86_64/03108bb57837f1736875975f5ffd102df088884fa767f0f5a681e8bae0ffc0aa.tar.xz /
ADD x86_64/0864c4603a4b5b26eed2f9aa1b6e754f1027551917ef5f2a37ede18cec937c9d.tar.xz /
ADD x86_64/0b01ebc7f66b4156a537a25f2208674e1fe407e4b34b97a64b264d057d724ef8.tar.xz /
ADD x86_64/6d8eb75c29f323e3a36690d6e34d43544385152b96b288c257331df977992532.tar.xz /
ADD x86_64/761c88239f2b5ece4cef391fe0b2701e31a023e99fa046ef31166c8e46364edb.tar.xz /
ADD x86_64/7daba6ca2d99b27900fe1e48452bb9c1fedb919e9609aa161e13eb62292b372a.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
