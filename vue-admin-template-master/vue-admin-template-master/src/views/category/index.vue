<template>
  <div>
    <!-- 新增分类按钮 -->
    <el-row>
      <el-button style="margin: 20px 20px;" type="primary" @click="onAddCategoryBtn">新增分类</el-button>
    </el-row>
    
    <!-- 分类列表区域 -->
    <el-table
      :data="categorys.filter(data => !search || data.categoryName.includes(search.toLowerCase()))"
      style="width: 100%">
      <el-table-column
        label="ID"
        prop="categoryId">
      </el-table-column>
      <el-table-column
        label="分类名称"
        prop="categoryName">
      </el-table-column>
      <el-table-column
        label="排序"
        prop="orderNum">
      </el-table-column>
      <el-table-column
        align="right">
        <template slot="header" slot-scope="scope">
          <el-input
            v-model="search"
            size="mini"
            placeholder="输入关键字搜索"/>
        </template>
        <template slot-scope="scope">
          <el-button
            size="mini"
            @click="handleEdit(scope.$index, scope.row)">编辑</el-button>
          <el-button
            size="mini"
            type="danger"
            @click="handleDelete(scope.$index, scope.row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    
    <!-- 分页 -->
    <el-pagination
      small
      layout="prev, pager, next"
      :total="total"
      :current-page="current"
      :page-size="size"
      @current-change="handleCurrentChange">
    </el-pagination>

    <!-- 新增分类对话框 -->
    <el-dialog
      title="新增分类"
      :visible.sync="centerDialogVisible"
      width="30%"
      center>
      <!-- 表单 -->
      <el-form ref="form" :model="category" label-width="80px">
        <el-form-item label="分类名称">
          <el-input v-model="category.categoryName"></el-input>
        </el-form-item>
        <el-form-item label="排序">
          <el-input v-model="category.orderNum"></el-input>
        </el-form-item>
      </el-form>
      <span slot="footer" class="dialog-footer">
        <el-button @click="centerDialogVisible = false">取 消</el-button>
        <el-button type="primary" @click="onConfirmBtn">确 定</el-button>
      </span>
    </el-dialog>

    <!-- 编辑分类区域 -->
    <el-dialog
      title="编辑分类"
      :visible.sync="centerDialogVisibleEdit"
      width="30%"
      center>
      <el-form ref="form" :model="categoryEdit" label-width="80px">
        <el-form-item label="分类名称">
          <el-input v-model="categoryEdit.categoryName"></el-input>
        </el-form-item>
        <el-form-item label="排序">
          <el-input v-model="categoryEdit.orderNum"></el-input>
        </el-form-item>
      </el-form>
      <span slot="footer" class="dialog-footer">
        <el-button @click="centerDialogVisibleEdit = false">取 消</el-button>
        <el-button type="primary" @click="onConfirmBtnEdit">确 定</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import { getCategoryList, addCategory, editCategory, deleteCategory } from '@/api/category.js'

export default {
  data() {
    return {
      categorys: [],
      search: '',
      total: 0,
      current: 1,
      size: 2,
      centerDialogVisible: false,
      centerDialogVisibleEdit: false,
      category: { categoryName: '', orderNum: '' },
      categoryEdit: {
        categoryId: '',
        categoryName: '',
        orderNum: ''
      }
    }
  },
  methods: {
    async getList() {
      let res = await getCategoryList({ currentPage: this.current, pageSize: this.size })
      console.log("完整的响应结构：", res)
      this.categorys = res.data?.records
      this.total = res.data?.total
      this.current = res.data?.current
      this.size = res.data?.size
    },
    handleCurrentChange(page) {
      console.log('当前页码：', page)
      this.current = page
      this.getList()
    },
    // 点击新增分类按钮
    onAddCategoryBtn() {
      this.centerDialogVisible = true
      // 清空表单数据
      this.category = { categoryName: '', orderNum: '' }
    },
    // 点击确定按钮
    async onConfirmBtn() {
      try {
        // 发送网络请求，新增分类
        console.log("输入的分类信息", this.category)
        let res = await addCategory(this.category)
        console.log("新增分类的响应结构：", res)
        this.$message({
          type: 'success',
          message: '新增成功!'
        })
      } catch (error) {
        console.log('新增分类错误：', error)
        this.$message({
          type: 'error',
          message: '新增失败!'
        })
      }
      this.centerDialogVisible = false // 关闭对话框
      this.getList() // 关闭对话框后，刷新分类列表
    },
    handleEdit(index, rowData) {
      // 设置为true,弹出对话框
      this.centerDialogVisibleEdit = true
      // 赋值
      this.categoryEdit = { ...rowData }
    },
    // 编辑后点击确定按钮
    async onConfirmBtnEdit() {
      try {
        console.log('编辑后的数据：', this.categoryEdit)
        let res = await editCategory(this.categoryEdit)
        console.log("编辑分类的响应结构：", res)
        this.$message({
          type: 'success',
          message: '编辑成功!'
        })
      } catch (error) {
        console.log('编辑分类错误：', error)
        this.$message({
          type: 'error',
          message: '编辑失败!'
        })
      }
      this.centerDialogVisibleEdit = false
      this.getList()
    },
    // 点击删除按钮
    handleDelete(index, rowData) {
      this.$confirm('是否确定删除此记录?', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(async () => {
        try {
          let res = await deleteCategory(rowData.categoryId)
          console.log("删除响应结构：", res)
          if (res.code == 200) {
            this.$message({
              type: 'success',
              message: '删除成功!'
            })
            this.getList()
          }
        } catch (error) {
          console.log('删除分类错误：', error)
          this.$message({
            type: 'error',
            message: '删除失败!'
          })
        }
      }).catch(() => {
        this.$message({
          type: 'info',
          message: '已取消删除'
        })
      })
    }
  },
  created() {
    this.getList()
  }
}
</script>

<style>

</style>