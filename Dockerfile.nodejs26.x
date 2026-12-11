FROM scratch
ADD x86_64/513b6b34a5e986dae7581894515015fe1cb64b9bca302a475568c692744cce82.tar.xz /
ADD x86_64/652a3ec6868ccb65c4491d852f7a50566ec6a1fa3e7bf1d2f8e25d1467f3f743.tar.xz /
ADD x86_64/6d8eb75c29f323e3a36690d6e34d43544385152b96b288c257331df977992532.tar.xz /
ADD x86_64/96c917c24914e1adea28437160b210172421d70275be232f25eae8b5940b3986.tar.xz /
ADD x86_64/a6a951579fe3c0759b1324b4e1dac00e26f32e15728e7ed46f8a245812bb87e4.tar.xz /
ADD x86_64/c34c71e184e6f74254fddb443510a0d8626aef5bac7918b99b5f0ee13cf58e04.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
