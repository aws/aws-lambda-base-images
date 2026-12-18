FROM scratch
ADD x86_64/05e1fb3aa55d5d41c3924aa5e00927c24bd730f648b9ad5cdd80008e33f2e3e2.tar.xz /
ADD x86_64/29f82a642ccec38b77bfc103df3b9ac45f4419b17731c97a9ff087293d3e322f.tar.xz /
ADD x86_64/6d8eb75c29f323e3a36690d6e34d43544385152b96b288c257331df977992532.tar.xz /
ADD x86_64/9879c8df64018796efd4e136531d61786341f539bcf14669cdad5ec1cec5f369.tar.xz /
ADD x86_64/9a01c27c916f478bd25c2d08138d798ac85f1a15ba5edffd18b5ae32d5500d08.tar.xz /
ADD x86_64/a649a0c99e43e9a8c380e246240b39caea91bdcceb8715782430cb96b02a9836.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
