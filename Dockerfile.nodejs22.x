FROM scratch
ADD x86_64/2d00bdae17f1c36f87232b6dd0222bda6068b6fa97e857cda2191bcd2c62dcc8.tar.xz /
ADD x86_64/33be80fe1019e7723fe1551714abcca4adcbda99d60b4e5de97f6658f4de89fa.tar.xz /
ADD x86_64/6d8eb75c29f323e3a36690d6e34d43544385152b96b288c257331df977992532.tar.xz /
ADD x86_64/83a1364d094dc760422836eaba2353e4be416e3e9991fc9d0e9bc79ce2cf1bc0.tar.xz /
ADD x86_64/9c6d0c1d6239f3977289699c75962a88714d3da183a636dce56e9a0a326258b7.tar.xz /
ADD x86_64/e4ac97d43170045cdb97dbe726dfc589775721ac84f1856d4d9fde29f8527021.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
