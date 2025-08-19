import React, { useState, useEffect } from 'react';
import axios from 'axios';
import { FaBox, FaShoppingBag, FaDollarSign } from 'react-icons/fa';

function Dashboard() {
    const [stats, setStats] = useState({
        totalProducts: 0,
        totalOrders: 0,
        totalRevenue: 0,
        recentOrders: []
    });

    useEffect(() => {
        // Gọi API lấy tất cả đơn hàng để tính tổng doanh thu và tổng số đơn hàng
        const fetchDashboardData = async () => {
            try {
                const ordersRes = await axios.get('http://localhost/TranThuc_CDTT_Laravel/public/api/orders');
                const orders = Array.isArray(ordersRes.data) ? ordersRes.data : (ordersRes.data.data || []);
                const totalRevenue = orders.reduce((sum, order) => sum + (order.amount || 0), 0);
                setStats(prev => ({
                    ...prev,
                    totalOrders: orders.length,
                    totalRevenue,
                    recentOrders: orders.slice(0, 5) // 5 đơn gần nhất
                }));
            } catch (error) {
                console.error('Error fetching orders:', error);
            }
        };
        fetchDashboardData();
    }, []);

    // Tính tổng doanh thu từ recentOrders
    const totalOrderRevenue = stats.recentOrders.reduce((sum, order) => sum + order.amount, 0);

    return (
        <div>
            <h2 style={{ color: '#e5e7eb', marginBottom: '2rem' }}>Dashboard</h2>
            
            <div className="dashboard-stats">
                <div className="stat-card products">
                    <h3>Tổng sản phẩm</h3>
                    <div className="value">{stats.totalProducts}</div>
                    <FaBox className="icon" />
                </div>
                <div className="stat-card orders">
                    <h3>Tổng đơn hàng</h3>
                    <div className="value">{stats.totalOrders}</div>
                    <FaShoppingBag className="icon" />
                </div>
                <div className="stat-card revenue">
                    <h3>Tổng doanh thu</h3>
                    <div className="value">
                        {stats.totalRevenue.toLocaleString('vi-VN')}đ
                    </div>
                    <FaDollarSign className="icon" />
                </div>
            </div>
            {/* Thêm tổng doanh thu từ đơn hàng */}
            <div style={{ margin: '1rem 0', fontWeight: 'bold', color: '#16a34a', fontSize: '18px' }}>
                Tổng doanh thu đơn hàng: {totalOrderRevenue.toLocaleString('vi-VN')}đ
            </div>
            
            <div className="table-container">
                <h3>Đơn hàng gần đây</h3>
                <table className="admin-table">
                    <thead>
                        <tr>
                            <th>Mã đơn hàng</th>
                            <th>Khách hàng</th>
                            <th>Ngày đặt</th>
                            <th>Tổng tiền</th>
                            <th>Trạng thái</th>
                        </tr>
                    </thead>
                    <tbody>
                        {stats.recentOrders.map(order => (
                            <tr key={order.id}>
                                <td>#{order.id}</td>
                                <td>{order.customer}</td>
                                <td>{new Date(order.date).toLocaleDateString('vi-VN')}</td>
                                <td>{order.amount.toLocaleString('vi-VN')}đ</td>
                                <td>
                                    <span className={`status-badge status-${order.status.toLowerCase()}`}>
                                        {order.status === 'Completed' ? 'Hoàn thành' :
                                         order.status === 'Processing' ? 'Đang xử lý' :
                                         order.status === 'Shipped' ? 'Đang giao' : order.status}
                                    </span>
                                </td>
                            </tr>
                        ))}
                    </tbody>
                </table>
            </div>
        </div>
    );
}

export default Dashboard; 