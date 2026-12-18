FROM scratch
ADD x86_64/425722f8966c37383641a2617a4326a5aa3c741b6e18e52906a10dc82ecebeb2.tar.xz /
ADD x86_64/449fd89e1a28a2a9372893244431727410d904fe0c476484403bd845e45cf538.tar.xz /
ADD x86_64/6d8eb75c29f323e3a36690d6e34d43544385152b96b288c257331df977992532.tar.xz /
ADD x86_64/8f0fd3c40a993b776cbdb7741f5c0ae597db3319dcc9ff2bd4e849fbfadaad4c.tar.xz /
ADD x86_64/97ae6dd9311c90b16224133aef04daa1e52bdf9c40292cbd35faca26c7863d99.tar.xz /
ADD x86_64/b81f644cd3bf434debb52785b9aa3a8d7c4af42cc5c82c83e4b606134ac6cbdd.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
