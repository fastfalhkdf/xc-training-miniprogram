# Vue Admin Template 改造方案

## 改造的步骤：

- 创建API接口 - 用于发送网络请求

- 配置路由 - 用于页面跳转

- 创建页面UI结构  - 参考Element UI

- 实现交互功能

## 1. 菜品分类管理

### 菜品分类列表

1.  **创建分类列表 API 接口**：
    
    *   在 `src/api/` 目录下新增文件 `category.js`。
    
    ```js
    import request from '@/utils/request.js'
    ```
    
    *   在该文件中定义分类列表函数，例如 `getCategoryList`。这些函数将使用 `src/utils/request.js` 发送 HTTP 请求。
    *   函数模版 - 参考此文档最后`模版->src/api/xx.js文件定义的函数模版`
    
2. **配置分类列表路由**：

   *   建立访问路径到vue组件的映射关系：`/category/list` => `@/views/category/index.vue`
   *   打开文件 `src/router/index.js`。
   *   在 `constantRoutes`  中添加一个新的路由配置
   *   路由配置模版 - 参考此文档最后`模版->src/router/inde.js路由配置模版`

3. **创建分类列表页面UI结构**：

   *   在 `src/views/` 目录下新增 `category` 文件夹，在 `category` 文件夹下新增 `index.vue` 文件，路径为 `src/views/category/index.vue`。
   *   .vue文件基本结构 - 参考此文档最后`模版->Vue中.vue文件基本结构`
   *   页面需要使用的组件 - 参考Element UI官网
       *   table组件
       *   分页组件

4. **实现交互功能**：

   *   加载分类列表数据

### 新增分类

*   在 `src/views/category/index.vue` 页面中添加一个“新增分类”按钮。
*   点击按钮后，弹出一个 `el-dialog` 对话框，包含一个表单用于输入分类名称。
*   表单提交时，调用 `src/api/category.js` 中的 `addCategory` 接口，成功后关闭对话框并刷新分类列表。

### 编辑分类

*   在分类列表的“操作”列中添加“编辑”按钮。
*   点击按钮后，弹出一个 `el-dialog` 对话框，表单预填充当前分类的名称。
*   表单提交时，调用 `src/api/category.js` 中的 `updateCategory` 接口，成功后关闭对话框并刷新分类列表。

### 删除分类

*   在分类列表的“操作”列中添加“删除”按钮。
*   点击按钮后，弹出一个 `MessageBox.confirm` 确认框进行二次确认。
*   确认删除后，调用 `src/api/category.js` 中的 `deleteCategory` 接口，成功后刷新分类列表。















## 模版

### src/api/xx.js文件定义的函数模版

get请求

```js
export function fname(params) {
  return request({
    url: 'xxxxx',
    method: 'get',
    params
  })
}
```

post请求

```js
export function addCategory(data) {
  return request({
    url: 'xx',
    method: 'post',
    data:data
  })
}
```



### src/router/index.js路由配置模版

```js
{
    path: '/xx',
    component: Layout,
    redirect: '/xx/xx',
    name: 'xx',
    meta: { title: 'xx', icon: 'xx' },
    children: [
      {
        path: 'xx',
        name: 'xxx',
        component: () => import('@/xxx.vue'),
        meta: { title: 'xx', icon: 'xx' }
      }
    ]
},
```



### Vue2中.vue文件基本结构

```vue
<template>
  
</template>

<script>
export default{
    data() {
        return {
            //定义数据
        }
    },
    methods: {
        //定义函数
    },
    created() {//生命周期函数，页面创建时调用
    }
}
</script>

<style>

</style>
```

