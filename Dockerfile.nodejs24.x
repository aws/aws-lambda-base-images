FROM scratch
ADD x86_64/0a8631c991c5e0044dfda3faf31b6e453410949132fdbff0765c1d1a45a4bd7a.tar.xz /
ADD x86_64/10523b644e0ce1f5034a9f510a2a352303f05c7fe352a5134773f868cf161ed9.tar.xz /
ADD x86_64/67e31d9e325c082a604fbba09364c8f03bfc8b7d0965fe82ca461339434dc4cf.tar.xz /
ADD x86_64/6d8eb75c29f323e3a36690d6e34d43544385152b96b288c257331df977992532.tar.xz /
ADD x86_64/9cf1dd186cb341b2a493a6ac8fe91361ca67650414f566af765e87f2c77bfba7.tar.xz /
ADD x86_64/ef44bf83d50749c2675b72e13eb8d875391c31f78194048bc6d9469786f26868.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
