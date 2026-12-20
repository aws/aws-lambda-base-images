FROM scratch

ADD 2c610ff51ca333c09222b8153aec5df83c87c1aa8385853a31baf1bdd72aa537.tar.xz /
ADD 33860c586e4026c249078684682220c24d983333c21985c1278bdbb4e57b5c90.tar.xz /
ADD 5ec908dde76a5a2127c54167c45fb72f6c5223164e9f6f0b7c5af2d900db7c42.tar.xz /
ADD 747be40bf0b17b0303c0d718942b37e6e0a312a0910afdb6bbabedb7611966bf.tar.xz /
ADD f64362d10fe169ddfc1d639ddf78f37421b817187ca2d12ee1ac2ae5209f5374.tar.xz /
ADD f8d0beaeeb623acc85c55242f9680d8e1dbefa6fd68b6da121b49e0d513f1e16.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
